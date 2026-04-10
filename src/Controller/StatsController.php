<?php

namespace App\Controller;

use Doctrine\DBAL\Connection;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

final class StatsController extends AbstractController
{
    // PAGE DES STATISTIQUES
    // Cette route affiche les différents classements (buteurs, passeurs, etc.) en temps réel.
    #[Route('/stats', name: 'app_stats')]
    public function index(): Response
    {
        // RÉCUPÉRATION DES DONNÉES DE L'API
        // On va chercher le fichier de base de la Premier League qui contient les infos des joueurs et des clubs.
        $bootstrap = json_decode(@file_get_contents("https://fantasy.premierleague.com/api/bootstrap-static/"), true);

        if (!$bootstrap) {
            return $this->render('stats/index.html.twig', [
                'scorers' => [], 'assists' => [], 'minutes' => [], 'cleansheets' => [], 'teams' => []
            ]);
        }

        // CORRESPONDANCE DES ÉQUIPES
        // On crée une liste pour pouvoir afficher le nom du club à la place de son simple numéro d'ID.
        $teams = [];
        foreach ($bootstrap['teams'] as $t) {
            $teams[$t['id']] = $t['name'];
        }

        $players = $bootstrap['elements'];

        // TRI DES CATÉGORIES (Top 10)
        // On crée des listes séparées pour chaque catégorie (Buts, Passes, Minutes jouées).
        // On trie chaque tableau du plus grand au plus petit pour avoir les meilleurs en haut.
        $scorers = $players;
        usort($scorers, fn($a, $b) => $b['goals_scored'] <=> $a['goals_scored']);

        $assists = $players;
        usort($assists, fn($a, $b) => $b['assists'] <=> $a['assists']);

        $minutes = $players;
        usort($minutes, fn($a, $b) => $b['minutes'] <=> $a['minutes']);

        // FILTRE SPÉCIFIQUE POUR LES GARDIENS
        // Pour les Clean Sheets (matchs sans but encaissé), on ne garde que les joueurs dont le type est 1 (Gardiens).
        $cleansheets = array_filter($players, fn($p) => $p['element_type'] === 1);
        usort($cleansheets, fn($a, $b) => $b['clean_sheets'] <=> $a['clean_sheets']);

        // ENVOI À LA VUE
        // On envoie les 10 premiers de chaque catégorie au template Twig pour l'affichage final.
        return $this->render('stats/index.html.twig', [
            'scorers'     => array_slice($scorers, 0, 10),
            'assists'     => array_slice($assists, 0, 10),
            'minutes'     => array_slice($minutes, 0, 10),
            'cleansheets' => array_slice($cleansheets, 0, 10),
            'teams'       => $teams,
        ]);
    }
}
