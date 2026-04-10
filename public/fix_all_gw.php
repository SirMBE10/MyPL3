<?php
// public/fix_all_gw.php
use Doctrine\DBAL\Connection;

// ÉTAPE 1 : Récupération des données de base de l'API Fantasy Premier League
// On transforme le flux JSON en tableau PHP pour pouvoir manipuler les données facilement.
$apiUrl = "https://fantasy.premierleague.com/api/bootstrap-static/";
$raw = file_get_contents($apiUrl);
$data = json_decode($raw, true);

// ÉTAPE 2 : Création d'un dictionnaire de correspondance
// L'API donne souvent des IDs (1, 2, 3...). On crée une liste teamNames
// pour associer chaque ID au vrai nom du club (ex: 1 => Arsenal).
$teamNames = [];
foreach ($data['teams'] as $t) {
    $teamNames[$t['id']] = $t['name'];
}

// ÉTAPE 3 : Récupération et tri des matchs (fixtures)
// On va chercher tous les matchs de la saison et on les organise par journée (Gameweek).
// On injecte les noms des clubs et les scores pour préparer l'affichage futur.
$fixturesUrl = "https://fantasy.premierleague.com/api/fixtures/";
$fixturesRaw = file_get_contents($fixturesUrl);
$allMatches = json_decode($fixturesRaw, true);

$gameweeks = [];
foreach ($allMatches as $m) {
    $gw = $m['event'];
    if (!$gw) continue;

    $gameweeks[$gw][] = [
        'finished' => $m['finished'],
        'score_h'  => $m['team_h_score'],
        'score_a'  => $m['team_a_score'],
        'kickoff'  => $m['kickoff_time'],
        'home'     => ['name' => $teamNames[$m['team_h']] ?? "Inconnu"],
        'away'     => ['name' => $teamNames[$m['team_a']] ?? "Inconnu"]
    ];
}

// ÉTAPE 4 : Système de mise en cache local
// Pour éviter de surcharger l'API et rendre le site plus rapide, on enregistre
// chaque journée dans un fichier JSON séparé dans le dossier Backend.
$cacheDir = __DIR__ . '/../src/Backend/';
foreach ($gameweeks as $num => $matches) {
    file_put_contents($cacheDir . "cache_gw_" . $num . ".json", json_encode($matches));
}

echo "TERMINÉ ! Les noms des clubs sont maintenant ceux de l'API officielle 2026.";
