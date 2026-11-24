<?php

namespace App\Repository;

use App\Entity\EstimateProducts;
use Doctrine\Bundle\DoctrineBundle\Repository\ServiceEntityRepository;
use Doctrine\Persistence\ManagerRegistry;

/**
 * @extends ServiceEntityRepository<EstimateProducts>
 *
 * @method EstimateProducts|null find($id, $lockMode = null, $lockVersion = null)
 * @method EstimateProducts|null findOneBy(array $criteria, array $orderBy = null)
 * @method EstimateProducts[]    findAll()
 * @method EstimateProducts[]    findBy(array $criteria, array $orderBy = null, $limit = null, $offset = null)
 */
class EstimateProductsRepository extends ServiceEntityRepository
{
    public function __construct(ManagerRegistry $registry)
    {
        parent::__construct($registry, EstimateProducts::class);
    }

    public function save(EstimateProducts $entity, bool $flush = false): void
    {
        $this->getEntityManager()->persist($entity);

        if ($flush) {
            $this->getEntityManager()->flush();
        }
    }

    public function remove(EstimateProducts $entity, bool $flush = false): void
    {
        $this->getEntityManager()->remove($entity);

        if ($flush) {
            $this->getEntityManager()->flush();
        }
    }
}
