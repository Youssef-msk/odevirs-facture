<?php

namespace App\Repository\Trait;

/**
 * Références séquentielles sans date : préfixe + 10 chiffres (ex : BL0000000001).
 */
trait SequentialReferenceTrait
{
    public function nextReference(): string
    {
        $prefix = self::REFERENCE_PREFIX;

        // Le "0" exclut les anciens formats contenant une date (BS-..., DV-2026-...).
        $last = $this->createQueryBuilder('e')
            ->select('MAX(e.reference)')
            ->andWhere('e.reference LIKE :prefix')
            ->setParameter('prefix', $prefix.'0%')
            ->getQuery()
            ->getSingleScalarResult();

        $next = $last ? ((int) substr($last, strlen($prefix))) + 1 : 1;

        return $prefix.str_pad((string) $next, 10, '0', STR_PAD_LEFT);
    }
}
