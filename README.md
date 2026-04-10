 MyPL v3 — Dashboard Premier League
Le Projet :
Très grand fan de Premier League (et surtout de Manchester United), j'ai dédié mes projets de cette année à la création d'une plateforme complète pour suivre le championnat anglais.

C'est la 3ème version de mon site.

v1 (l'année derniere ) : Site en html/css/js 

v2 (Semestre 2) : Refonte du site mais cette fois ci en PhP

v3 (Actuelle) : Migration vers Symfony après l'avoir découvert en cours.Version optimisée avec système de cache, espace de commentaires et gestion de profil.

Malheureusement, je n'ai pas gardé de copies des v1 et v2 car j'ai retravaillé directement sur la même base, mais l'évolution entre le PHP "de base" du début et l'architecture Symfony actuelle est énorme.

 Nouveautés & Améliorations (v3)
 Espace Résumés & Interaction
Système Vidéo : Création d'une page dédiée aux résumés de matchs. Les admins peuvent poster les dernières vidéos YouTube officielles des clubs.

Commentaires : Mise en place d'un système de commentaires sous chaque vidéo pour permettre aux fans de débattre (utilisation de relations ManyToOne entre Users, Vidéos et Commentaires).

 Optimisation des Performances (Le défi du Cache)
Sur la page Matchs, j'ai rencontré un gros problème : charger les journées de championnat via l'API officielle prenait parfois plus de 20 secondes.

Solution : J'ai mis en place un système de cache local en JSON. L'application vérifie si la journée est déjà stockée sur le serveur. Si oui, l'affichage est instantané. Sinon, elle récupère et stocke les données pour les prochaines visites.

 Statistiques Fiables
Dans les versions précédentes, les statistiques des joueurs n'étaient pas toujours à jour. J'ai remanié la page Stats et créé un contrôleur d'administration qui permet de synchroniser les buts, passes et clean sheets avec les données de la vraie vie de la saison 2025-2026.

 Espace Profil (Prototype)
Nouveauté majeure : la page Mon Profil.

Permet de modifier son pseudo et son club favori.

Upload de photo : Gestion de l'upload d'images avec nettoyage du nom du fichier (Slugger).

Note : J'aurais voulu ajouter plus de fonctionnalités (stats persos, favoris), mais ces dernières semaines on avait beaucoup de projets à rendre, ca m'a pas permis d'aller plus loin pour le moment.

 Inscription & Debugging
J'ai repris la page Register de la v2 mais j'ai dû corriger un bug chiant : le choix du club favori restait à null en base de données lors de l'inscription. J'ai dû modifier le contrôleur pour récupérer manuellement la donnée du formulaire et forcer la persistance.

Coté Technique
Framework : Symfony 6.4 / 7

Base de données : sur phpmyadmin MySQL (Doctrine ORM)

API : Fantasy Premier League Official API

Frontend : Twig & Bootstrap

Feedback
J'ai présenté ce projet à mon prof de PHP. On a pas mal discuté de l'architecture et des appels API. Il m'a donné quelques conseils sur l'optimisation et il a vraiment kiffé le résultat final et la logique derrière le système de cache !
Un point important à noter : lors du projet , j'ai été confronté à des temps de réponse extrêmement élevés (plusieurs dizaines de secondes par page). Après avoir isolé le code, on a remarqué que le problème ne venait pas de la logique PHP, mais d'une latence de ouf lors de l'initialisation de Symfony. J'en ai discuté avec M. Roussel (le prof de PHP), et même après avoir vérifié le cache, les extensions comme Xdebug ou les conflits IPv6/DNS, on a pas trouvé de solution miracle à l'heure actuelle. Ce qui est bizarre c'est que des fois sur mon pc fixe tout va bien, je suis a 2000-3000 ms max, et des fois sur le pc portable ca monte jusque 45000 ms.
Le problème n'étant pas matériel car il m'arrive aussi d'avoir des temps relativement courts sur pc portable.
En tout cas j'espère que ca ne gachera pas l'experience de l'utilisateur.
