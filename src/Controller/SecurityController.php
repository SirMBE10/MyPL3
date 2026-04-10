<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Authentication\AuthenticationUtils;

class SecurityController extends AbstractController
{
    // PAGE DE CONNEXION (LOGIN)
    // Cette route affiche le formulaire de connexion et gère les erreurs de saisie
    #[Route(path: '/login', name: 'app_login')]
    public function login(AuthenticationUtils $authenticationUtils): Response
    {
        // GESTION DES ERREURS ET DU DERNIER PSEUDO
        // On récupère l'erreur si l'utilisateur s'est trompé de mot de passe.
        // On garde aussi le dernier identifiant tapé pour éviter de le réécrire.
        $error = $authenticationUtils->getLastAuthenticationError();
        $lastUsername = $authenticationUtils->getLastUsername();

        return $this->render('security/login.html.twig', [
            'last_username' => $lastUsername,
            'error' => $error
        ]);
    }

    // DÉCONNEXION (LOGOUT)
    // Cette méthode reste vide car c'est Symfony qui intercepte l'URL '/logout'
    // et déconnecte l'utilisateur automatiquement selon la config du firewall.
    #[Route(path: '/logout', name: 'app_logout')]
    public function logout(): void
    {
        throw new \LogicException('This method can be blank - it will be intercepted by the logout key on your firewall.');
    }
}
