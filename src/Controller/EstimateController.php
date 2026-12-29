<?php

namespace App\Controller;

use App\Entity\Estimate;
use App\Entity\EstimateProducts;
use App\Entity\Sales;
use App\Entity\SalesProducts;
use App\Form\EstimateType;
use App\Repository\EstimateRepository;
use App\Repository\ProductsRepository;
use App\Repository\SalesRepository;
use App\Service\AmountToWords;
use Doctrine\ORM\EntityManagerInterface;
use Dompdf\Dompdf;
use Dompdf\Options;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\HeaderUtils;
use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/crm/estimate')]
class EstimateController extends AbstractController
{
    private const PAYMENT_MODES = [
        '3' => 'Espèce',
        '1' => 'Chèque',
        '5' => 'Virement',
        '2' => 'Effet',
        '4' => 'Autre',
    ];

    /** Durée de validité par défaut d'un nouveau devis. */
    private const DEFAULT_VALIDITY = '+30 days';

    public function __construct(
        private readonly EntityManagerInterface $em,
        private readonly EstimateRepository $estimateRepository,
        private readonly ProductsRepository $productsRepository,
    ) {
    }

    #[Route('/', name: 'app_estimate_index', methods: ['GET'])]
    public function index(Request $request): Response
    {
        $status = $request->query->get('status');
        if (!array_key_exists((string) $status, Estimate::STATUS_LABELS)) {
            $status = null;
        }

        return $this->render('estimate/index.html.twig', [
            'estimates' => $this->estimateRepository->findForList($status),
            'currentStatus' => $status,
            'statusLabels' => Estimate::STATUS_LABELS,
        ]);
    }

    #[Route('/new', name: 'app_estimate_new', methods: ['GET', 'POST'])]
    public function new(Request $request): Response
    {
        $estimate = new Estimate();
        $estimate->setReference($this->estimateRepository->uniqueReference());
        $estimate->setValidityDate(new \DateTimeImmutable(self::DEFAULT_VALIDITY));
        $estimate->setCreatedAt(new \DateTimeImmutable());
        $estimate->setEnabled(1);
        $estimate->setDeleted(0);

        return $this->handleForm($request, $estimate, true);
    }

    #[Route('/{id}/edit', name: 'app_estimate_edit', methods: ['GET', 'POST'], requirements: ['id' => '\d+'])]
    public function edit(Request $request, Estimate $estimate): Response
    {
        if ($estimate->isLocked() && $request->isMethod('POST')) {
            $this->addFlash('success', 'Ce devis est verrouillé : il a déjà été converti en bon de livraison.');

            return $this->redirectToRoute('app_estimate_edit', ['id' => $estimate->getId()]);
        }

        return $this->handleForm($request, $estimate, false);
    }

    #[Route('/{id}/delete', name: 'app_estimate_delete', methods: ['GET', 'POST'], requirements: ['id' => '\d+'])]
    public function delete(Request $request, Estimate $estimate): Response
    {
        $token = $request->request->get('_token') ?? $request->query->get('_token');
        if ($this->isCsrfTokenValid('delete'.$estimate->getId(), $token)) {
            $this->estimateRepository->remove($estimate, true);
            $this->addFlash('success', 'Devis supprimé');
        }

        return $this->redirectToRoute('app_estimate_index', [], Response::HTTP_SEE_OTHER);
    }

    #[Route('/{id}/duplicate', name: 'app_estimate_duplicate', methods: ['GET'], requirements: ['id' => '\d+'])]
    public function duplicate(Request $request, Estimate $source): Response
    {
        if (!$this->isCsrfTokenValid('duplicate'.$source->getId(), $request->query->get('_token'))) {
            return $this->redirectToRoute('app_estimate_index');
        }

        $copy = new Estimate();
        $copy->setReference($this->estimateRepository->uniqueReference());
        $copy->setCustomer($source->getCustomer());
        $copy->setComment($source->getComment());
        $copy->setPaymentMode($source->getPaymentMode());
        $copy->setStatus(Estimate::STATUS_DRAFT);
        $copy->setValidityDate(new \DateTimeImmutable(self::DEFAULT_VALIDITY));
        $copy->setCreatedAt(new \DateTimeImmutable());
        $copy->setUpdatedAt(new \DateTimeImmutable());
        $copy->setEnabled(1);
        $copy->setDeleted(0);

        foreach ($source->getEstimateProducts() as $line) {
            $newLine = (new EstimateProducts())
                ->setProduct($line->getProduct())
                ->setQuantity($line->getQuantity())
                ->setTaxe($line->getTaxe())
                ->setTaxeType($line->getTaxeType())
                ->setPriceHt($line->getPriceHt())
                ->setPriceTotalHt($line->getPriceTotalHt())
                ->setPriceTtc($line->getPriceTtc())
                ->setPriceTotalTtc($line->getPriceTotalTtc());
            $newLine->setCreatedAt(new \DateTimeImmutable());
            $newLine->setUpdatedAt(new \DateTimeImmutable());
            $copy->addEstimateProduct($newLine);
            $this->em->persist($newLine);
        }
        $copy->recalculateTotals();

        $this->em->persist($copy);
        $this->em->flush();

        $this->addFlash('success', 'Devis dupliqué : '.$copy->getReference());

        return $this->redirectToRoute('app_estimate_edit', ['id' => $copy->getId()]);
    }

    #[Route('/{id}/print', name: 'app_estimate_print', methods: ['GET'], requirements: ['id' => '\d+'])]
    public function print(Estimate $estimate, AmountToWords $amountToWords): Response
    {
        $logoDir = $this->getParameter('kernel.project_dir').'/public/assets/images/crm/logo/';

        $html = $this->renderView('models/estimate/pdf.html.twig', [
            'estimate' => $estimate,
            'paymentModes' => self::PAYMENT_MODES,
            'pdf_frame' => $this->imageToBase64($logoDir.'print_frame.png'),
            'amountText' => $amountToWords->convert((float) $estimate->getAmountTotalTtc()),
        ]);

        $options = new Options();
        $options->set('isHtml5ParserEnabled', true);
        $options->set('defaultFont', 'Arial');

        $dompdf = new Dompdf($options);
        $dompdf->setPaper('A4', 'portrait');
        $dompdf->loadHtml($html);
        $dompdf->render();

        $fileName = 'Devis '.$estimate->getReference().'.pdf';

        return new Response($dompdf->output(), Response::HTTP_OK, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => HeaderUtils::makeDisposition(HeaderUtils::DISPOSITION_INLINE, $fileName),
        ]);
    }

    /**
     * Transforme le devis en bon de livraison (Sales) : copie des lignes et sortie du stock.
     * Le devis est ensuite verrouillé.
     */
    #[Route('/{id}/generate/sales', name: 'app_estimate_generate', methods: ['GET'], requirements: ['id' => '\d+'])]
    public function generateSale(Request $request, Estimate $estimate, SalesRepository $salesRepository): Response
    {
        if ($estimate->isLocked()) {
            return $this->redirectToRoute('app_sales_edit', ['id' => $estimate->getSale()->getId()]);
        }

        if (!$this->isCsrfTokenValid('generate'.$estimate->getId(), $request->query->get('_token'))) {
            return $this->redirectToRoute('app_estimate_edit', ['id' => $estimate->getId()]);
        }

        if ($estimate->getEstimateProducts()->isEmpty()) {
            $this->addFlash('success', 'Impossible de convertir un devis sans produit.');

            return $this->redirectToRoute('app_estimate_edit', ['id' => $estimate->getId()]);
        }

        $now = new \DateTimeImmutable();

        $sale = new Sales();
        $sale->setReference($salesRepository->uniqueReference());
        $sale->setInvoiceNumber(0);
        $sale->setGeneratedInvoice(false);
        $sale->setCreatedAt($now);
        $sale->setUpdatedAt($now);
        $sale->setEnabled(1);
        $sale->setDeleted(0);
        $sale->setCustomer($estimate->getCustomer());
        $sale->setPaymentMode($estimate->getPaymentMode() ?? '3');
        $sale->setComment(trim(($estimate->getComment() ?? '').' (Devis '.$estimate->getReference().')'));
        $sale->setAmountTotalTaxe((float) $estimate->getAmountTotalTaxe());
        $sale->setAmoutTotalHt((float) $estimate->getAmoutTotalHt());
        $sale->setAmountTotalTtc((float) $estimate->getAmountTotalTtc());
        $this->em->persist($sale);

        foreach ($estimate->getEstimateProducts() as $line) {
            $product = $line->getProduct();

            $saleLine = new SalesProducts();
            $saleLine->setSale($sale);
            $saleLine->setProduct($product);
            $saleLine->setQuantity($line->getQuantity());
            $saleLine->setCreatedAt($now);
            $saleLine->setUpdatedAt($now);
            $saleLine->setPriceHt($line->getPriceHt());
            $saleLine->setPriceTotalHt($line->getPriceTotalHt());
            $saleLine->setPriceTtc($line->getPriceTtc());
            $saleLine->setPriceTotalTtc($line->getPriceTotalTtc());
            $saleLine->setTaxeType($line->getTaxeType());
            $saleLine->setTaxe($line->getTaxe());
            $this->em->persist($saleLine);

            // Même règle que la création d'un BL : le stock est décrémenté.
            if ($product) {
                $product->setQuantity($product->getQuantity() - $line->getQuantity());
            }
        }

        $estimate->setSale($sale);
        $estimate->setStatus(Estimate::STATUS_CONVERTED);
        $estimate->setUpdatedAt($now);

        $this->em->flush();

        $this->addFlash('success', 'Bon de livraison généré à partir du devis '.$estimate->getReference());

        return $this->redirectToRoute('app_sales_edit', ['id' => $sale->getId()], Response::HTTP_SEE_OTHER);
    }

    #[Route('/search/product', name: 'app_estimate_product_search', methods: ['GET', 'POST'])]
    public function searchProduct(Request $request): JsonResponse
    {
        return new JsonResponse($this->productsRepository->findForEstimate(
            $request->request->get('query', $request->query->get('query', '')),
            $request->query->get('alreadySelectedProducts'),
        ));
    }

    private function handleForm(Request $request, Estimate $estimate, bool $isNew): Response
    {
        $form = $this->createForm(EstimateType::class, $estimate, ['edit' => !$isNew]);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $date = \DateTimeImmutable::createFromFormat('!Y-m-d', (string) $request->request->get('estimateDate'));
            if ($date) {
                $estimate->setCreatedAt($date);
            }
            $estimate->setUpdatedAt(new \DateTimeImmutable());
            if ($isNew) {
                // Conserve la référence affichée, sauf si elle a été prise entre-temps.
                $estimate->setReference($this->estimateRepository->uniqueReference($estimate->getReference()));
            }

            $this->syncLines($estimate, $request->request->all('dataEstimateProducts'));

            $this->em->persist($estimate);
            $this->em->flush();

            $this->addFlash('success', $isNew ? 'Devis créé' : 'Devis enregistré');

            return $this->redirectToRoute('app_estimate_edit', ['id' => $estimate->getId()], Response::HTTP_SEE_OTHER);
        }

        return $this->render('estimate/edit.html.twig', [
            'estimate' => $estimate,
            'form' => $form->createView(),
            'isNew' => $isNew,
        ]);
    }

    /**
     * Remplace les lignes du devis par celles postées. Les prix HT / totaux sont recalculés
     * côté serveur à partir du PU TTC et de la quantité (TVA 20%).
     */
    private function syncLines(Estimate $estimate, array $lines): void
    {
        foreach ($estimate->getEstimateProducts()->toArray() as $oldLine) {
            $estimate->removeEstimateProduct($oldLine);
            $this->em->remove($oldLine);
        }

        $now = new \DateTimeImmutable();
        foreach ($lines as $data) {
            $product = isset($data['id']) && ctype_digit((string) $data['id'])
                ? $this->productsRepository->find((int) $data['id'])
                : null;
            if (!$product) {
                continue;
            }

            $quantity = max(1, (int) ($data['quantity'] ?? 1));
            $priceTtc = round($this->toFloat($data['priceTtc'] ?? $product->getPrice()), 2);
            $priceHt = round($priceTtc / (1 + Estimate::TVA_RATE), 2);

            $line = (new EstimateProducts())
                ->setProduct($product)
                ->setQuantity($quantity)
                ->setTaxe((float) $product->getRate())
                ->setTaxeType('default_taxe')
                ->setPriceHt($priceHt)
                ->setPriceTotalHt(round($priceHt * $quantity, 2))
                ->setPriceTtc($priceTtc)
                ->setPriceTotalTtc(round($priceTtc * $quantity, 2));
            $line->setCreatedAt($now);
            $line->setUpdatedAt($now);

            $estimate->addEstimateProduct($line);
            $this->em->persist($line);
        }

        $estimate->recalculateTotals();
    }

    private function toFloat(mixed $value): float
    {
        return (float) str_replace([' ', ','], ['', '.'], (string) $value);
    }

    private function imageToBase64(string $path): string
    {
        if (!is_file($path)) {
            return '';
        }

        return 'data:image/'.pathinfo($path, PATHINFO_EXTENSION).';base64,'.base64_encode(file_get_contents($path));
    }
}
