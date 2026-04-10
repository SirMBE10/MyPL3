<?php
namespace App\Form;

use App\Entity\User;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\Extension\Core\Type\CheckboxType;
use Symfony\Component\Form\Extension\Core\Type\PasswordType;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\Form\Extension\Core\Type\CountryType;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Validator\Constraints\IsTrue;
use Symfony\Component\Validator\Constraints\Length;
use Symfony\Component\Validator\Constraints\NotBlank;

class RegistrationFormType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('email')
            ->add('pseudo') // Ajouté
            ->add('pays', CountryType::class, [
                'placeholder' => 'Sélectionnez votre pays',
                'preferred_choices' => ['FR', 'BE', 'CH', 'GB'], // Met les plus courants en haut
            ])   // Ajouté
            ->add('clubFavori', ChoiceType::class, [
                'choices'  => [
                    'Arsenal' => 'Arsenal',
                    'Aston Villa' => 'Aston Villa',
                    'Bournemouth' => 'Bournemouth',
                    'Brentford' => 'Brentford',
                    'Burnley' => 'Burnley',
                    'Brighton' => 'Brighton',
                    'Chelsea' => 'Chelsea',
                    'Crystal Palace' => 'Crystal Palace',
                    'Everton' => 'Everton',
                    'Fulham' => 'Fulham',
                    'Liverpool' => 'Liverpool',
                    'Leeds' => 'Leeds',
                    'Man City' => 'Man City',
                    'Man Utd' => 'Man Utd',
                    'Newcastle' => 'Newcastle',
                    'Nott\'m Forest' => 'Nott\'m Forest',
                    'Spurs' => 'Spurs',
                    'Sunderland' => 'Sunderland',
                    'West Ham' => 'West Ham',
                    'Wolves' => 'Wolves',
                ],
                'expanded' => true,
                'multiple' => false,
            ])
            ->add('agreeTerms', CheckboxType::class, [
                'mapped' => false,
                'constraints' => [new IsTrue(['message' => 'Vous devez accepter les conditions.'])],
            ])
            ->add('plainPassword', PasswordType::class, [
                'mapped' => false,
                'attr' => ['autocomplete' => 'new-password'],
            ])
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => User::class,
        ]);
    }
}
