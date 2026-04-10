<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use App\Entity\MatchVideo;
use App\Entity\Comment;
use App\Repository\MatchVideoRepository;
use Doctrine\ORM\EntityManagerInterface;

final class MatchController extends AbstractController
{
    // AFFICHAGE DES SCORES (JOURNÉES DE CHAMPIONNAT)
    // On utilise le paramètre "gw"  pour charger le bon fichier de cache JSON.
    // On passe aussi la liste des logos pour que Twig puisse afficher les images des clubs.
    #[Route('/matchs', name: 'app_match')]
    public function index(Request $request): Response
    {
        $gw = $request->query->get('gw', 31);
        $cachePath = $this->getParameter('kernel.project_dir') . '/src/Backend/cache_gw_' . $gw . '.json';

        $clubLogos = [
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
        ];

        $matches = [];
        if (file_exists($cachePath)) {
            $matches = json_decode(file_get_contents($cachePath), true);
        }

        return $this->render('match/index.html.twig', [
            'username'   => 'Fan de PL',
            'matches'    => $matches,
            'current_gw' => (int)$gw,
            'clubLogos'  => $clubLogos
        ]);
    }

    // LISTE DES VIDÉOS (RÉSUMÉS)
    // On récupère toutes les vidéos enregistrées en base de données par l'admin.
    // on les trie par ID descendant pour avoir les plus récentes en haut de page.
    #[Route('/matches/videos', name: 'app_match_videos')]
    public function listVideos(MatchVideoRepository $repo): Response
    {
        return $this->render('matches/videos.html.twig', [
            'videos' => $repo->findBy([], ['id' => 'DESC']),
        ]);
    }

    // PAGE VIDÉO ET SYSTÈME DE COMMENTAIRES
    // Cette route affiche le lecteur YouTube et gère l'ajout des commentaires en BDD.
    // On crée une relation entre le commentaire, l'utilisateur connecté et la vidéo.
    #[Route('/matches/video/{id}', name: 'app_match_video_show')]
    public function showVideo(MatchVideo $video, Request $request, EntityManagerInterface $em): Response
    {
        if ($request->isMethod('POST') && $this->getUser()) {
            $content = $request->request->get('content');

            if ($content) {
                $comment = new Comment();
                $comment->setContent($content);
                $comment->setCreatedAt(new \DateTimeImmutable());
                $comment->setAuthor($this->getUser());
                $comment->setVideo($video);

                $em->persist($comment);
                $em->flush();

                return $this->redirectToRoute('app_match_video_show', ['id' => $video->getId()]);
            }
        }

        return $this->render('matches/video_show.html.twig', [
            'video' => $video,
        ]);
    }
}
