<?php

namespace App\Entity;

use App\Entity\Trait\CreatedAtTrait;
use App\Entity\Trait\statusTrait;
use App\Repository\EstimateRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: EstimateRepository::class)]
class Estimate
{
    use CreatedAtTrait;
    use statusTrait;

    public const STATUS_DRAFT = 'brouillon';
    public const STATUS_SENT = 'envoye';
    public const STATUS_ACCEPTED = 'accepte';
    public const STATUS_REFUSED = 'refuse';
    public const STATUS_CONVERTED = 'converti';

    /** Statuts sélectionnables manuellement (le statut "converti" est posé par la conversion en BL). */
    public const STATUS_CHOICES = [
        'Brouillon' => self::STATUS_DRAFT,
        'Envoyé' => self::STATUS_SENT,
        'Accepté' => self::STATUS_ACCEPTED,
        'Refusé' => self::STATUS_REFUSED,
    ];

    public const STATUS_LABELS = [
        self::STATUS_DRAFT => 'Brouillon',
        self::STATUS_SENT => 'Envoyé',
        self::STATUS_ACCEPTED => 'Accepté',
        self::STATUS_REFUSED => 'Refusé',
        self::STATUS_CONVERTED => 'Converti en BL',
    ];

    public const STATUS_BADGES = [
        self::STATUS_DRAFT => 'secondary',
        self::STATUS_SENT => 'info',
        self::STATUS_ACCEPTED => 'success',
        self::STATUS_REFUSED => 'danger',
        self::STATUS_CONVERTED => 'primary',
    ];

    /** Taux de TVA appliqué (identique aux BL / factures). */
    public const TVA_RATE = 0.2;

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\ManyToOne(fetch: 'EAGER')]
    #[ORM\JoinColumn(nullable: false)]
    private ?Customers $customer = null;

    #[ORM\OneToMany(mappedBy: 'estimate', targetEntity: EstimateProducts::class, cascade: ['remove'])]
    #[ORM\OrderBy(['id' => 'ASC'])]
    private Collection $estimateProducts;

    #[ORM\Column(length: 50)]
    private ?string $reference = null;

    #[ORM\Column(length: 255, nullable: true)]
    private ?string $comment = null;

    #[ORM\Column(length: 30, options: ['default' => self::STATUS_DRAFT])]
    private string $status = self::STATUS_DRAFT;

    #[ORM\Column(length: 255, nullable: true)]
    private ?string $paymentMode = null;

    #[ORM\Column(type: Types::DATE_IMMUTABLE, nullable: true)]
    private ?\DateTimeImmutable $validityDate = null;

    /** Bon de livraison (Sales) généré à partir de ce devis. */
    #[ORM\OneToOne]
    #[ORM\JoinColumn(name: 'sale_id', nullable: true, onDelete: 'SET NULL')]
    private ?Sales $sale = null;

    #[ORM\Column]
    private ?float $amoutTotalHt = 0;

    #[ORM\Column]
    private ?float $amountTotalTaxe = 0;

    #[ORM\Column]
    private ?float $amountTotalTtc = 0;

    public function __construct()
    {
        $this->estimateProducts = new ArrayCollection();
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getCustomer(): ?Customers
    {
        return $this->customer;
    }

    public function setCustomer(?Customers $customer): self
    {
        $this->customer = $customer;

        return $this;
    }

    /**
     * @return Collection<int, EstimateProducts>
     */
    public function getEstimateProducts(): Collection
    {
        return $this->estimateProducts;
    }

    public function addEstimateProduct(EstimateProducts $estimateProduct): self
    {
        if (!$this->estimateProducts->contains($estimateProduct)) {
            $this->estimateProducts->add($estimateProduct);
            $estimateProduct->setEstimate($this);
        }

        return $this;
    }

    public function removeEstimateProduct(EstimateProducts $estimateProduct): self
    {
        $this->estimateProducts->removeElement($estimateProduct);

        return $this;
    }

    public function getReference(): ?string
    {
        return $this->reference;
    }

    public function setReference(string $reference): self
    {
        $this->reference = $reference;

        return $this;
    }

    public function getComment(): ?string
    {
        return $this->comment;
    }

    public function setComment(?string $comment): self
    {
        $this->comment = $comment;

        return $this;
    }

    public function getStatus(): string
    {
        return $this->status;
    }

    public function setStatus(?string $status): self
    {
        $this->status = $status ?? self::STATUS_DRAFT;

        return $this;
    }

    public function getStatusLabel(): string
    {
        return self::STATUS_LABELS[$this->status] ?? $this->status;
    }

    public function getStatusBadge(): string
    {
        return self::STATUS_BADGES[$this->status] ?? 'secondary';
    }

    public function getPaymentMode(): ?string
    {
        return $this->paymentMode;
    }

    public function setPaymentMode(?string $paymentMode): self
    {
        $this->paymentMode = $paymentMode;

        return $this;
    }

    public function getValidityDate(): ?\DateTimeImmutable
    {
        return $this->validityDate;
    }

    public function setValidityDate(?\DateTimeImmutable $validityDate): self
    {
        $this->validityDate = $validityDate;

        return $this;
    }

    public function isExpired(): bool
    {
        return $this->validityDate !== null
            && !$this->isLocked()
            && $this->validityDate < new \DateTimeImmutable('today');
    }

    public function getSale(): ?Sales
    {
        return $this->sale;
    }

    public function setSale(?Sales $sale): self
    {
        $this->sale = $sale;

        return $this;
    }

    /** Un devis converti en BL n'est plus modifiable. */
    public function isLocked(): bool
    {
        return $this->sale !== null;
    }

    public function getAmoutTotalHt(): ?float
    {
        return $this->amoutTotalHt;
    }

    public function setAmoutTotalHt(float $amoutTotalHt): self
    {
        $this->amoutTotalHt = $amoutTotalHt;

        return $this;
    }

    public function getAmountTotalTaxe(): ?float
    {
        return $this->amountTotalTaxe;
    }

    public function setAmountTotalTaxe(float $amountTotalTaxe): self
    {
        $this->amountTotalTaxe = $amountTotalTaxe;

        return $this;
    }

    public function getAmountTotalTtc(): ?float
    {
        return $this->amountTotalTtc;
    }

    public function setAmountTotalTtc(float $amountTotalTtc): self
    {
        $this->amountTotalTtc = $amountTotalTtc;

        return $this;
    }

    /** Recalcule les totaux à partir des lignes (TTC saisi, HT et TVA déduits). */
    public function recalculateTotals(): self
    {
        $totalTtc = 0.0;
        foreach ($this->estimateProducts as $line) {
            $totalTtc += (float) $line->getPriceTotalTtc();
        }
        $totalHt = $totalTtc / (1 + self::TVA_RATE);

        $this->amountTotalTtc = round($totalTtc, 2);
        $this->amoutTotalHt = round($totalHt, 2);
        $this->amountTotalTaxe = round($totalTtc - $totalHt, 2);

        return $this;
    }
}
