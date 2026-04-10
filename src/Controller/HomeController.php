<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Bundle\SecurityBundle\Security;
use Symfony\Contracts\HttpClient\HttpClientInterface;

class HomeController extends AbstractController
{
    // CONFIGURATION DES LOGOS
    // On définit une liste fixe pour lier le nom d'un club à son fichier image.
    private const CLUB_LOGOS = [
        "Arsenal" => "arsenal.png", "Man City" => "manchestercity.png",
        "Liverpool" => "liverpool.png", "Man Utd" => "manchesterunited.png",
        "Chelsea" => "chelsea.png", "Aston Villa" => "astonvilla.png",
        "Bournemouth" => "bournemouth.png", "Brentford" => "brentford.png",
        "Brighton" => "brighton.png", "Crystal Palace" => "crystalpalace.png",
        "Everton" => "everton.png", "Fulham" => "fulham.png",
        "Newcastle" => "newcastle.png", "Spurs" => "tottenham.png",
        "West Ham" => "westham.png", "Wolves" => "wolves.png",
        "Nott'm Forest" => "nottingham.png", "Burnley" => "burnley.png",
        "Leeds" => "leeds.png", "Sunderland" => "sunderland.png"
    ];

    #[Route('/', name: 'app_home')]
    public function index(Security $security): Response
    {
        $user = $security->getUser();

        // RÉCUPÉRATION DES DONNÉES (API + CACHE)
        // on récupère les matchs et les équipes. Si l'API met du temps on utilise un fichier de cache.
        $data = $this->getFplData();
        if (!$data) return $this->render('home/index.html.twig', ['nextMatch' => null, 'upcomingMatches' => []]);

        $fixtures = $data['fixtures'];
        $teams = $data['teams'];

        $nextMatch = null;
        $upcomingMatches = [];

        // PERSONNALISATION POUR L'UTILISATEUR
        // si l'utilisateur est connecté et a un club favori, on cherche le prochain match de son équipe.
        if ($user && $user->getClubFavori()) {
            $favClubName = $user->getClubFavori();

            $myTeamId = null;
            foreach ($teams as $id => $t) {
                if ($t['name'] === $favClubName) { $myTeamId = $id; break; }
            }

            if ($myTeamId) {
                foreach ($fixtures as $f) {
                    if (!$f['finished'] && ($f['team_h'] == $myTeamId || $f['team_a'] == $myTeamId)) {
                        $nextMatch = $this->formatMatchData($f, $teams, $fixtures);
                        break;
                    }
                }
            }
        }

        // LISTE DES PROCHAINS MATCHS pour quand on est pas co
        // On parcourt les matchs non terminés pour afficher les 3 prochaines rencontres du championnat.
        $count = 0;
        foreach ($fixtures as $f) {
            if (!$f['finished']) {
                $upcomingMatches[] = [
                    'home_team' => $teams[$f['team_h']]['name'],
                    'away_team' => $teams[$f['team_a']]['name'],
                    'date' => (new \DateTime($f['kickoff_time']))->format('d/m'),
                    'time' => (new \DateTime($f['kickoff_time']))->format('H:i'),
                ];
                $count++;
                if ($count >= 3) break;
            }
        }

        return $this->render('home/index.html.twig', [
            'nextMatch' => $nextMatch,
            'upcomingMatches' => $upcomingMatches,
            'clubLogos' => self::CLUB_LOGOS
        ]);
    }

    // SYSTÈME DE CACHE
    // pour essayer de charger le site plus vite , on enregistre les données de l'API dans un fichier JSON local pendant 30 minutes.
    private function getFplData(): ?array
    {
        $cacheFile = $this->getParameter('kernel.project_dir') . '/var/cache/fpl_data.json';

        if (file_exists($cacheFile) && (time() - filemtime($cacheFile) < 1800)) {
            return json_decode(file_get_contents($cacheFile), true);
        }

        $bootstrap = json_decode(@file_get_contents("https://fantasy.premierleague.com/api/bootstrap-static/"), true);
        $fixtures = json_decode(@file_get_contents("https://fantasy.premierleague.com/api/fixtures/"), true);

        if (!$bootstrap || !$fixtures) return null;

        $teams = [];
        foreach ($bootstrap['teams'] as $t) {
            $teams[$t['id']] = ['name' => $t['name'], 'short' => $t['short_name']];
        }

        $data = ['teams' => $teams, 'fixtures' => $fixtures];
        file_put_contents($cacheFile, json_encode($data));

        return $data;
    }

    // On regroupe ici le nom du stade, les logos, le classement et la forme (V/N/D) des deux équipes.
    private function formatMatchData($f, $teams, $allFixtures): array
    {
        $homeId = $f['team_h'];
        $awayId = $f['team_a'];

        $ranks = $this->calculateRanks($allFixtures, array_keys($teams));

        $stadiums = [
            "Arsenal"       => "Emirates Stadium",
            "Man City"      => "Etihad Stadium",
            "Liverpool"     => "Anfield",
            "Man Utd"       => "Old Trafford",
            "Chelsea"       => "Stamford Bridge",
            "Aston Villa"   => "Villa Park",
            "Spurs"         => "Tottenham Hotspur Stadium",
            "Newcastle"     => "St James' Park",
            "Bournemouth"   => "Vitality Stadium",
            "Brentford"     => "Gtech Community Stadium",
            "Brighton"      => "Amex Stadium",
            "Crystal Palace" => "Selhurst Park",
            "Everton"       => "Goodison Park",
            "Fulham"        => "Craven Cottage",
            "West Ham"      => "London Stadium",
            "Wolves"        => "Molineux Stadium",
            "Nott'm Forest" => "City Ground",
            "Sunderland"    => "Stadium of Light",
            "Leeds"         => "Elland Road",
            "Burnley"       => "Turf Moor"
        ];
        return [
            'venue' => $stadiums[$teams[$homeId]['name']] ?? 'Premier League Stadium',
            'kickoff' => new \DateTime($f['kickoff_time']),
            'referee' => 'Anthony Taylor',
            'home' => [
                'name' => $teams[$homeId]['name'],
                'logo' => self::CLUB_LOGOS[$teams[$homeId]['name']] ?? 'default.png',
                'rank' => $ranks[$homeId] ?? '?',
                'form' => $this->calculateForm($homeId, $allFixtures)
            ],
            'away' => [
                'name' => $teams[$awayId]['name'],
                'logo' => self::CLUB_LOGOS[$teams[$awayId]['name']] ?? 'default.png',
                'rank' => $ranks[$awayId] ?? '?',
                'form' => $this->calculateForm($awayId, $allFixtures)
            ]
        ];
    }

    // CALCUL DE LA FORME (5 derniers matchs)
    // On analyse les résultats précédents pour obtenir la série (Victoire, Nul, Défaite).
    private function calculateForm($teamId, $fixtures): array
    {
        $completed = array_filter($fixtures, fn($f) => $f['finished'] && ($f['team_h'] == $teamId || $f['team_a'] == $teamId));
        usort($completed, fn($a, $b) => strtotime($b['kickoff_time']) <=> strtotime($a['kickoff_time']));

        $form = [];
        foreach (array_slice($completed, 0, 5) as $m) {
            $isHome = $m['team_h'] == $teamId;
            $myScore = $isHome ? $m['team_h_score'] : $m['team_a_score'];
            $oppScore = $isHome ? $m['team_a_score'] : $m['team_h_score'];

            if ($myScore > $oppScore) $form[] = 'V';
            elseif ($myScore == $oppScore) $form[] = 'N';
            else $form[] = 'D';
        }
        return array_reverse($form);
    }

    // CALCUL DU CLASSEMENT TEMPORAIRE
    // Comme on n'a pas de table classement, on le recalcule rapidement pour afficher la place du club.
    private function calculateRanks($fixtures, $teamIds): array
    {
        $table = [];
        foreach ($teamIds as $id) $table[$id] = ['pts' => 0, 'gd' => 0];

        foreach ($fixtures as $f) {
            if ($f['finished']) {
                $h = $f['team_h']; $a = $f['team_a'];
                $hs = $f['team_h_score']; $as = $f['team_a_score'];
                $table[$h]['gd'] += ($hs - $as);
                $table[$a]['gd'] += ($as - $hs);
                if ($hs > $as) $table[$h]['pts'] += 3;
                elseif ($as > $hs) $table[$a]['pts'] += 3;
                else { $table[$h]['pts'] += 1; $table[$a]['pts'] += 1; }
            }
        }

        uasort($table, fn($a, $b) => [$b['pts'], $b['gd']] <=> [$a['pts'], $a['gd']]);

        $ranks = []; $i = 1;
        foreach ($table as $id => $val) { $ranks[$id] = $i++; }
        return $ranks;
    }
}
