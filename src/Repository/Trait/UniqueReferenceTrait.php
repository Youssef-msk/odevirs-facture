<?php

namespace App\Repository\Trait;

/**
 * Références aléatoires sans date : préfixe + 10 chiffres (ex : BL4829105736), jamais déjà utilisées.
 */
trait UniqueReferenceTrait
{
    /**
     * @param string|null $wanted référence à conserver si elle est encore libre
     */
    public function uniqueReference(?string $wanted = null): string
    {
        $reference = $wanted ?: $this->randomReference();
        while ($this->count(['reference' => $reference]) > 0) {
            $reference = $this->randomReference();
        }

        return $reference;
    }

    private function randomReference(): string
    {
        // Commence à 1000000000 : toujours 10 chiffres, sans zéro au début.
        return self::REFERENCE_PREFIX.random_int(1000000000, 9999999999);
    }
}
