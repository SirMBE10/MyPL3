<?php

namespace App\Controller;

use App\Entity\User;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Attribute\IsGranted;
use Symfony\Component\HttpFoundation\Request;
use App\Entity\MatchVideo;

// SÉCURITÉ : On bloque l'accès à tout le contrôleur.
// Seuls ceux qui ont le rôle 'ROLE_ADMIN' peuvent voir ces pages.
#[IsGranted('ROLE_ADMIN')]
class AdminController extends AbstractController
{
    // AFFICHAGE DU DASHBOARD
    // On récupère la liste de tous les inscrits pour pouvoir les gérer depuis l'interface admin.
    #[Route('/admin/dashboard', name: 'app_admin_dashboard')]
    public function index(EntityManagerInterface $em): Response
    {
        $users = $em->getRepository(User::class)->findAll();

        return $this->render('admin/dashboard.html.twig', [
            'users' => $users,
        ]);
    }

    // AJOUT D'UNE VIDÉO YOUTUBE
    //  traite le formulaire pour ajouter un nouveau résumé de match.
    #[Route('/admin/video/add', name: 'app_admin_video_add', methods: ['POST'])]
    public function addVideo(Request $request, EntityManagerInterface $em): Response
    {
        // On récupère les infos envoyées par le formulaire (Titre et lien URL)
        $title = $request->request->get('title');
        $url = $request->request->get('url');

        if ($title && $url) {
            $ytId = null;

            //'EXTRACTIONn DE L'ID YOUTUBE
            // On analyse l'URL pour ne garder que l'identifiant de la vidéo.
            // On gère les deux formats de liens long court".
            if (str_contains($url, 'v=')) {
                $queryString = parse_url($url, PHP_URL_QUERY);
                parse_str($queryString, $params);
                $ytId = $params['v'] ?? null;
            }
            elseif (str_contains($url, 'youtu.be/')) {
                $path = parse_url($url, PHP_URL_PATH);
                $ytId = trim($path, '/');
            }

            // ENREGISTREMENT EN BASE DE DONNÉES
            // Si on a bien trouvé l'ID, on crée une nouvelle entité MatchVideo et on sauvegarde.
            if ($ytId) {
                $video = new MatchVideo();
                $video->setTitle($title);
                $video->setYoutubeId($ytId);

                $em->persist($video);
                $em->flush();

                $this->addFlash('success', 'La vidéo a été ajoutée avec succès !');
            } else {
                $this->addFlash('error', 'Impossible d\'extraire l\'ID de cette URL.');
            }
        }

        // On redirige vers le dashboard pour voir le résultat
        return $this->redirectToRoute('app_admin_dashboard');
    }
}
