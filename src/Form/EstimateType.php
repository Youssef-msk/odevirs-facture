<?php

namespace App\Form;

use App\Entity\Customers;
use App\Entity\Estimate;
use App\Repository\CustomersRepository;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;

class EstimateType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('reference', null, [
                'attr' => ['readonly' => 'readonly'],
            ])
            ->add('comment', null, [
                'required' => false,
            ])
            ->add('customer', EntityType::class, [
                'class' => Customers::class,
                'choice_label' => 'company',
                'label' => 'Client',
                'placeholder' => 'Séléctionner un client',
                'query_builder' => function (CustomersRepository $cr) {
                    return $cr->createQueryBuilder('d')
                        ->orderBy('d.company', 'ASC');
                },
            ])
            ->add('status', ChoiceType::class, [
                'choices' => Estimate::STATUS_CHOICES,
            ])
            ->add('validityDate', DateType::class, [
                'widget' => 'single_text',
                'input' => 'datetime_immutable',
                'required' => false,
            ])
            ->add('paymentMode', ChoiceType::class, [
                'required' => false,
                'placeholder' => '-',
                'choices' => [
                    'Espèce' => '3',
                    'Chèque' => '1',
                    'Virement' => '5',
                    'Effet' => '2',
                    'Autre' => '4',
                ],
            ])
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => Estimate::class,
            'edit' => false,
        ]);
    }
}
