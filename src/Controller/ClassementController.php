<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

final class ClassementController extends AbstractController
{
    #[Route('/classement', name: 'app_classement')]
    public function index(): Response
    {
        // RÉCUPÉRATION DES DONNÉES DE L'API
        // On récupère les résultats des fixtures et les informations des équipes (bootstrap).
        // On transforme le JSON en tableaux PHP pour pouvoir faire nos calculs.
        $fixturesUrl  = 'https://fantasy.premierleague.com/api/fixtures/';
        $bootstrapUrl = 'https://fantasy.premierleague.com/api/bootstrap-static/';

        $fixtures  = json_decode(@file_get_contents($fixturesUrl), true);
        $bootstrap = json_decode(@file_get_contents($bootstrapUrl), true);

        if (!$fixtures || !$bootstrap || !isset($bootstrap['teams'])) {
            return new Response("Impossible de charger le classement pour le moment.");
        }

        // INITIALISATION DU TABLEAU DES ÉQUIPES
        // On crée une liste vide pour chaque club avec des compteurs à zéro (points, victoires, buts, etc.).
        $teams = [];
        foreach ($bootstrap['teams'] as $t) {
            $id   = $t['id'];
            $code = $t['short_name'];

            $teams[$id] = [
                'id'              => $id,
                'name'            => $t['name'],
                'short'           => $code,
                'played'          => 0,
                'wins'            => 0,
                'draws'           => 0,
                'losses'          => 0,
                'goals_for'       => 0,
                'goals_against'   => 0,
                'goal_difference' => 0,
                'points'          => 0
            ];
        }

        // CALCUL DES STATISTIQUES
        // On boucle sur tous les matchs terminés. Selon le score, on ajoute les points (3, 1 ou 0)
        // et on met à jour la différence de buts pour l'équipe à domicile et l'équipe à l'extérieur.
        foreach ($fixtures as $f) {
            if (empty($f['finished']) || !$f['finished']) {
                continue;
            }

            $homeId = $f['team_h'];
            $awayId = $f['team_a'];
            $hs     = $f['team_h_score'];
            $as     = $f['team_a_score'];

            if (!isset($teams[$homeId]) || !isset($teams[$awayId])) {
                continue;
            }

            $teams[$homeId]['played']++;
            $teams[$awayId]['played']++;

            $teams[$homeId]['goals_for']     += $hs;
            $teams[$homeId]['goals_against'] += $as;
            $teams[$awayId]['goals_for']     += $as;
            $teams[$awayId]['goals_against'] += $hs;

            $teams[$homeId]['goal_difference'] = $teams[$homeId]['goals_for'] - $teams[$homeId]['goals_against'];
            $teams[$awayId]['goal_difference'] = $teams[$awayId]['goals_for'] - $teams[$awayId]['goals_against'];

            if ($hs > $as) {
                $teams[$homeId]['wins']++;
                $teams[$awayId]['losses']++;
                $teams[$homeId]['points'] += 3;
            } elseif ($hs < $as) {
                $teams[$awayId]['wins']++;
                $teams[$homeId]['losses']++;
                $teams[$awayId]['points'] += 3;
            } else {
                $teams[$homeId]['draws']++;
                $teams[$awayId]['draws']++;
                $teams[$homeId]['points']++;
                $teams[$awayId]['points']++;
            }
        }


        // On trie le tableau pour mettre les équipes avec le plus de points en haut.
        // En cas d'égalité, on regarde la différence de buts, puis la meilleure attaque.
        usort($teams, function($a, $b) {
            if ($a['points'] !== $b['points']) {
                return $b['points'] <=> $a['points'];
            }
            if ($a['goal_difference'] !== $b['goal_difference']) {
                return $b['goal_difference'] <=> $a['goal_difference'];
            }
            return $b['goals_for'] <=> $a['goals_for'];
        });

        // GESTION DES LOGOS
        // Petit tableau de correspondance pour lier les codes des clubs (ex: ARS) à leurs fichiers images.
        $clubLogos = [
            "ARS" => "arsenal.png", "MCI" => "manchestercity.png", "CHE" => "chelsea.png",
            "SUN" => "sunderland.png", "TOT" => "tottenham.png", "AVL" => "astonvilla.png",
            "MUN" => "manchesterunited.png", "LIV" => "liverpool.png", "BOU" => "bournemouth.png",
            "CRY" => "crystalpalace.png", "BHA" => "brighton.png", "BRE" => "brentford.png",
            "EVE" => "everton.png", "NEW" => "newcastle.png", "FUL" => "fulham.png",
            "LEE" => "leeds.png", "BUR" => "burnley.png", "WHU" => "westham.png",
            "NFO" => "nottingham.png", "WOL" => "wolves.png"
        ];

        // ENVOI À LA VUE
        // On transmet le classement final et les logos au template Twig pour l'affichage.
        return $this->render('classement/index.html.twig', [
            'teams' => $teams,
            'clubLogos' => $clubLogos,
        ]);
    }
}
