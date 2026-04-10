<?php

namespace App\Controller;

use App\Entity\User;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\String\Slugger\SluggerInterface;
use Symfony\Component\Security\Http\Attribute\IsGranted;

class ProfileController extends AbstractController
{
    // PAGE DE PROFIL ET MODIFICATIONS
    // Cette route permet à l'utilisateur de voir ses infos et de les modifier.
    // L'accès est réservé aux personnes connectées (ROLE_USER).
    #[Route('/profile', name: 'app_profile')]
    #[IsGranted('ROLE_USER')]
    public function index(Request $request, EntityManagerInterface $em, SluggerInterface $slugger): Response
    {
        /** @var User $user */
        $user = $this->getUser(); // On récupère l'objet de l'utilisateur actuellement connecté

        // TRAITEMENT DU FORMULAIRE (POST)
        // Si l'utilisateur a cliqué sur "Enregistrer", on récupère les nouvelles données.
        if ($request->isMethod('POST')) {
            $user->setPseudo($request->request->get('pseudo'));
            $user->setClubFavori($request->request->get('club'));
            $user->setPreferredPlayer($request->request->get('player'));

            // GESTION DE LA PHOTO DE PROFIL
            // On vérifie si un fichier a été envoyé. Si oui, on lui donne un nom unique
            // pour éviter les doublons et on le déplace dans le dossier public/uploads.
            $file = $request->files->get('photo');
            if ($file) {
                $originalFilename = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
                $safeFilename = $slugger->slug($originalFilename); // On nettoie le nom du fichier
                $newFilename = $safeFilename.'-'.uniqid().'.'.$file->guessExtension();

                $file->move($this->getParameter('kernel.project_dir') . '/public/uploads/profiles', $newFilename);
                $user->setProfilePicture($newFilename); // On enregistre le nom du fichier en BDD
            }

            // SAUVEGARDE ET REDIRECTION
            // On valide les changements dans la base de données et on affiche un message de succès.
            $em->flush();
            $this->addFlash('success', 'Profil mis à jour !');
            return $this->redirectToRoute('app_profile');
        }

        return $this->render('profile/index.html.twig', [
            'user' => $user,
        ]);
    }
}
