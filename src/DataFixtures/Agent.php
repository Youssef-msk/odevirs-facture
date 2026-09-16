<?php

namespace App\DataFixtures;

use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;
use App\Entity\Agent as AppUser;
use Symfony\Component\PasswordHasher\Hasher\UserPasswordHasherInterface;

class Agent extends Fixture
{
    private $userPasswordHasherInterface;

    public function __construct (UserPasswordHasherInterface $userPasswordHasherInterface)
    {
        $this->userPasswordHasherInterface = $userPasswordHasherInterface;
    }

    public function load(ObjectManager $manager): void
    {
        $user = new AppUser();
        $user->setEmail("zakaria@gmail.com");
        $user->setPassword(
            $this->userPasswordHasherInterface->hashPassword(
                $user, "b.zakaria@3de_"
            )
        );

        $user->setCreatedAt(new \DateTimeImmutable());
        $user->setUpdatedAt(new \DateTimeImmutable());

        $user->setFirstName("Zakaria");
        $user->setLastName("Benmassaoud");
        $user->setUsername("b.zakaria");

        $manager->persist($user);
        $manager->flush();
    }
}
