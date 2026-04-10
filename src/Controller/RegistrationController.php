<?php

namespace App\Controller;

use App\Entity\User;
use App\Form\RegistrationFormType;
use App\Security\AppAuthenticator;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Bundle\SecurityBundle\Security;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\PasswordHasher\Hasher\UserPasswordHasherInterface;
use Symfony\Component\Routing\Attribute\Route;

class RegistrationController extends AbstractController
{
    // FORMULAIRE D'INSCRIPTION
    // Cette route gère la création d'un nouvel utilisateur sur le site.
    #[Route('/register', name: 'app_register')]
    public function register(Request $request, UserPasswordHasherInterface $userPasswordHasher, Security $security, EntityManagerInterface $entityManager): Response
    {
        $user = new User();
        $form = $this->createForm(RegistrationFormType::class, $user);
        $form->handleRequest($request);

        // TRAITEMENT DES DONNEES RECUES
        // Si le formulaire est envoyé et valide, on commence à remplir l'objet User.
        if ($form->isSubmitted() && $form->isValid()) {
            /** @var User $user */
            $user = $form->getData();

            // RÉCUPÉRATION DU CLUB FAVORI
            // On va chercher manuellement le club choisi dans la liste déroulante
            // pour l'enregistrer directement dans le profil de l'utilisateur.
            $requestData = $request->request->all('registration_form');
            $clubChoisi = $requestData['clubFavori'] ?? null;

            if ($clubChoisi) {
                $user->setClubFavori($clubChoisi);
            }

            // SECURITE : HACHAGE DU MOT DE PASSE
            //  On Hashe le mdp avant de l'enregistrer dans la base de données
            $plainPassword = $form->get('plainPassword')->getData();
            $user->setPassword($userPasswordHasher->hashPassword($user, $plainPassword));

            // SAUVEGARDE ET CONNEXION AUTOMATIQUE
            // On enregistre l'utilisateur en BDD et on le connecte immédiatement
            // pour qu'il n'ait pas à se reconnecter juste après son inscription.
            $entityManager->persist($user);
            $entityManager->flush();

            return $security->login($user, AppAuthenticator::class, 'main');
        }

        // AFFICHAGE DE LA PAGE
        // On envoie le formulaire et la liste des logos a Twig.
        return $this->render('registration/register.html.twig', [
            'registrationForm' => $form->createView(),
            'clubLogos' => [
                "Arsenal" => "arsenal.png",
                "Aston Villa" => "astonvilla.png",
                "Bournemouth" => "bournemouth.png",
                "Brentford" => "brentford.png",
                "Burnley" => "burnley.png",
                "Brighton" => "brighton.png",
                "Chelsea" => "chelsea.png",
                "Crystal Palace" => "crystalpalace.png",
                "Everton" => "everton.png",
                "Fulham" => "fulham.png",
                "Liverpool" => "liverpool.png",
                "Leeds" => "leeds.png",
                "Man City" => "manchestercity.png",
                "Man Utd" => "manchesterunited.png",
                "Newcastle" => "newcastle.png",
                "Nott'm Forest" => "nottingham.png",
                "Spurs" => "tottenham.png",
                "Sunderland" => "sunderland.png",
                "West Ham" => "westham.png",
                "Wolves" => "wolves.png",
            ]
        ]);
    }
}
