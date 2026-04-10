<?php

namespace App\Controller\Admin;

use Doctrine\DBAL\Connection;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class StatsUpdateController extends AbstractController
{
    #[Route('/admin/update-stats', name: 'admin_update_stats')]
    public function updateStats(Connection $connection): Response
    {
        // CONNEXION À L'API OFFICIELLE
        // On récupère le flux JSON qui contient toutes les statistiques des joueurs pour la saison 2026.
        $url = 'https://fantasy.premierleague.com/api/bootstrap-static/';
        $jsonData = @file_get_contents($url);

        if (!$jsonData) {
            return new Response("Erreur : Impossible de contacter l'API.");
        }

        $data = json_decode($jsonData, true);

        // SYNCHRONISATION AVEC LA BASE DE DONNÉES
        // On boucle sur chaque joueur reçu de l'API pour mettre à jour ses stats dans notre table.
        // On utilise "UPDATE" au lieu d' "INSERT" pour ne pas créer de doublons et garder les joueurs actuels.
        $count = 0;
        foreach ($data['elements'] as $playerData) {
            $connection->executeStatement(
                "UPDATE joueurs SET
                    buts = :buts,
                    passes = :passes,
                    cleansheets = :clean,
                    minutes = :minutes,
                    photo = :photo
                 WHERE fpl_id = :fpl_id",
                [
                    'buts'    => $playerData['goals_scored'],
                    'passes'  => $playerData['assists'],
                    'clean'   => $playerData['clean_sheets'],
                    'minutes' => $playerData['minutes'],
                    'photo'   => $playerData['code'],
                    'fpl_id'  => $playerData['id']
                ]
            );
            $count++;
        }

        // RETOUR D'INFORMATION
        // Un simple message pour confirmer en admin que la mise à jour s'est bien passée.
        return new Response("C'est fait ! $count joueurs ont été synchronisés.");
    }
}
