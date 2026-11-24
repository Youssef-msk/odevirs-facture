<?php

namespace App\Entity;

use App\Entity\Trait\CreatedAtTrait;
use App\Repository\EstimateProductsRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: EstimateProductsRepository::class)]
class EstimateProducts
{
    use CreatedAtTrait;

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\ManyToOne(fetch: 'EAGER')]
    private ?Products $product = null;

    // La colonne s'appelle "sale_id" depuis la migration initiale de la table.
    #[ORM\ManyToOne(inversedBy: 'estimateProducts')]
    #[ORM\JoinColumn(name: 'sale_id', nullable: false)]
    private ?Estimate $estimate = null;

    #[ORM\Column]
    private ?int $quantity = null;

    #[ORM\Column]
    private ?float $taxe = null;

    #[ORM\Column]
    private ?string $taxeType = null;

    #[ORM\Column]
    private ?float $priceHt = null;

    #[ORM\Column]
    private ?float $priceTotalHt = null;

    #[ORM\Column]
    private ?float $priceTtc = null;

    #[ORM\Column]
    private ?float $priceTotalTtc = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getProduct(): ?Products
    {
        return $this->product;
    }

    public function setProduct(?Products $product): self
    {
        $this->product = $product;

        return $this;
    }

    public function getEstimate(): ?Estimate
    {
        return $this->estimate;
    }

    public function setEstimate(?Estimate $estimate): self
    {
        $this->estimate = $estimate;

        return $this;
    }

    public function getQuantity(): ?int
    {
        return $this->quantity;
    }

    public function setQuantity(int $quantity): self
    {
        $this->quantity = $quantity;

        return $this;
    }

    public function getTaxe(): ?float
    {
        return $this->taxe;
    }

    public function setTaxe(?float $taxe): self
    {
        $this->taxe = $taxe;

        return $this;
    }

    public function getTaxeType(): ?string
    {
        return $this->taxeType;
    }

    public function setTaxeType(?string $taxeType): self
    {
        $this->taxeType = $taxeType;

        return $this;
    }

    public function getPriceHt(): ?float
    {
        return $this->priceHt;
    }

    public function setPriceHt(?float $priceHt): self
    {
        $this->priceHt = $priceHt;

        return $this;
    }

    public function getPriceTotalHt(): ?float
    {
        return $this->priceTotalHt;
    }

    public function setPriceTotalHt(?float $priceTotalHt): self
    {
        $this->priceTotalHt = $priceTotalHt;

        return $this;
    }

    public function getPriceTtc(): ?float
    {
        return $this->priceTtc;
    }

    public function setPriceTtc(?float $priceTtc): self
    {
        $this->priceTtc = $priceTtc;

        return $this;
    }

    public function getPriceTotalTtc(): ?float
    {
        return $this->priceTotalTtc;
    }

    public function setPriceTotalTtc(?float $priceTotalTtc): self
    {
        $this->priceTotalTtc = $priceTotalTtc;

        return $this;
    }
}
