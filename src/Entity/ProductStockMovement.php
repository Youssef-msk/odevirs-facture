<?php

namespace App\Entity;

use App\Repository\ProductStockMovementRepository;
use Doctrine\ORM\Mapping as ORM;

/**
 * Trace des variations de stock d'un article existant
 * (ex : achat d'un article dont le nom existe déjà -> seule la quantité est augmentée).
 */
#[ORM\Entity(repositoryClass: ProductStockMovementRepository::class)]
class ProductStockMovement
{
    public const TYPE_PURCHASE = 'purchase';

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\ManyToOne(fetch: 'EAGER')]
    #[ORM\JoinColumn(nullable: false, onDelete: 'CASCADE')]
    private ?Products $product = null;

    #[ORM\ManyToOne]
    #[ORM\JoinColumn(nullable: true, onDelete: 'SET NULL')]
    private ?Purchases $purchase = null;

    #[ORM\Column(length: 30)]
    private string $type = self::TYPE_PURCHASE;

    /** Quantité ajoutée au stock par ce mouvement */
    #[ORM\Column]
    private int $quantity = 0;

    /** Stock avant / après la dernière application du mouvement */
    #[ORM\Column]
    private int $quantityBefore = 0;

    #[ORM\Column]
    private int $quantityAfter = 0;

    /** Prix saisis sur la ligne d'achat (historique uniquement, la fiche article n'est pas modifiée) */
    #[ORM\Column(nullable: true)]
    private ?float $pricePurchase = null;

    #[ORM\Column(nullable: true)]
    private ?float $priceRevient = null;

    #[ORM\Column(nullable: true)]
    private ?float $price = null;

    #[ORM\Column(nullable: true)]
    private ?float $priceHt = null;

    #[ORM\Column(length: 255, nullable: true)]
    private ?string $comment = null;

    #[ORM\Column(type: 'datetime_immutable')]
    private ?\DateTimeImmutable $createdAt = null;

    #[ORM\Column(type: 'datetime_immutable')]
    private ?\DateTimeImmutable $updatedAt = null;

    public function __construct()
    {
        $this->createdAt = new \DateTimeImmutable();
        $this->updatedAt = new \DateTimeImmutable();
    }

    public function getId(): ?int { return $this->id; }

    public function getProduct(): ?Products { return $this->product; }
    public function setProduct(Products $product): self { $this->product = $product; return $this; }

    public function getPurchase(): ?Purchases { return $this->purchase; }
    public function setPurchase(?Purchases $purchase): self { $this->purchase = $purchase; return $this; }

    public function getType(): string { return $this->type; }
    public function setType(string $type): self { $this->type = $type; return $this; }

    public function getQuantity(): int { return $this->quantity; }
    public function setQuantity(int $quantity): self { $this->quantity = $quantity; return $this; }

    public function getQuantityBefore(): int { return $this->quantityBefore; }
    public function setQuantityBefore(int $quantityBefore): self { $this->quantityBefore = $quantityBefore; return $this; }

    public function getQuantityAfter(): int { return $this->quantityAfter; }
    public function setQuantityAfter(int $quantityAfter): self { $this->quantityAfter = $quantityAfter; return $this; }

    public function getPricePurchase(): ?float { return $this->pricePurchase; }
    public function setPricePurchase(?float $pricePurchase): self { $this->pricePurchase = $pricePurchase; return $this; }

    public function getPriceRevient(): ?float { return $this->priceRevient; }
    public function setPriceRevient(?float $priceRevient): self { $this->priceRevient = $priceRevient; return $this; }

    public function getPrice(): ?float { return $this->price; }
    public function setPrice(?float $price): self { $this->price = $price; return $this; }

    public function getPriceHt(): ?float { return $this->priceHt; }
    public function setPriceHt(?float $priceHt): self { $this->priceHt = $priceHt; return $this; }

    public function getComment(): ?string { return $this->comment; }
    public function setComment(?string $comment): self { $this->comment = $comment; return $this; }

    public function getCreatedAt(): ?\DateTimeImmutable { return $this->createdAt; }
    public function setCreatedAt(\DateTimeImmutable $createdAt): self { $this->createdAt = $createdAt; return $this; }

    public function getUpdatedAt(): ?\DateTimeImmutable { return $this->updatedAt; }
    public function setUpdatedAt(\DateTimeImmutable $updatedAt): self { $this->updatedAt = $updatedAt; return $this; }
}
