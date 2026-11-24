<?php

namespace App\Repository;

use App\Entity\Estimate;
use Doctrine\Bundle\DoctrineBundle\Repository\ServiceEntityRepository;
use Doctrine\Persistence\ManagerRegistry;

/**
 * @extends ServiceEntityRepository<Estimate>
 *
 * @method Estimate|null find($id, $lockMode = null, $lockVersion = null)
 * @method Estimate|null findOneBy(array $criteria, array $orderBy = null)
 * @method Estimate[]    findAll()
 * @method Estimate[]    findBy(array $criteria, array $orderBy = null, $limit = null, $offset = null)
 */
class EstimateRepository extends ServiceEntityRepository
{
    public function __construct(ManagerRegistry $registry)
    {
        parent::__construct($registry, Estimate::class);
    }

    public function save(Estimate $entity, bool $flush = false): void
    {
        $this->getEntityManager()->persist($entity);

        if ($flush) {
            $this->getEntityManager()->flush();
        }
    }

    public function remove(Estimate $entity, bool $flush = false): void
    {
        $this->getEntityManager()->remove($entity);

        if ($flush) {
            $this->getEntityManager()->flush();
        }
    }

    /**
     * @return Estimate[]
     */
    public function findForList(?string $status = null): array
    {
        $qb = $this->createQueryBuilder('e')
            ->andWhere('e.deleted = 0')
            ->orderBy('e.id', 'DESC');

        if ($status) {
            $qb->andWhere('e.status = :status')->setParameter('status', $status);
        }

        return $qb->getQuery()->getResult();
    }

    /**
     * Prochaine référence séquentielle de l'année : DV-2026-0001, DV-2026-0002...
     */
    public function nextReference(?\DateTimeInterface $date = null): string
    {
        $prefix = sprintf('DV-%s-', ($date ?? new \DateTimeImmutable())->format('Y'));

        $last = $this->createQueryBuilder('e')
            ->select('e.reference')
            ->andWhere('e.reference LIKE :prefix')
            ->setParameter('prefix', $prefix.'%')
            ->orderBy('e.reference', 'DESC')
            ->setMaxResults(1)
            ->getQuery()
            ->getOneOrNullResult();

        $next = $last ? ((int) substr($last['reference'], strlen($prefix))) + 1 : 1;

        return $prefix.str_pad((string) $next, 4, '0', STR_PAD_LEFT);
    }
}
