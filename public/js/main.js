// J'attends que tout le contenu de la page soit chargé avant d'exécuter le script.
document.addEventListener("DOMContentLoaded", () => {

    /* ============================================================
       GESTION DU SON SUR LA VIDÉO (PAGE D'ACCUEIL)
       ------------------------------------------------------------
       Ici je gère un bouton qui permet d'activer le son sur la vidéo
    ============================================================ */
    const unmuteBtn = document.getElementById("unmuteBtn");

    if (unmuteBtn) {
        unmuteBtn.addEventListener("click", () => {

            // Je récupère la vidéo YouTube intégrée si elle existe
            const iframe = document.querySelector(".video-wrapper iframe");

            // Je modifie l'URL pour retirer "mute=1" (vu dans la doc YouTube)
            if (iframe) {
                let url = iframe.src;
                url = url.replace("mute=1", "mute=0");
                iframe.src = url;
            }

            // Une fois le son activé, j'enlève le bouton
            unmuteBtn.style.display = "none";
        });
    }

    /* ============================================================
       SÉLECTION DU CLUB FAVORI (PAGE REGISTER)
       ------------------------------------------------------------
       Ici je récupère toutes les cartes de clubs.
       Quand on clique sur une carte, j'enregistre le club choisi.
    ============================================================ */
    document.querySelectorAll(".club-card").forEach(card => {

        card.addEventListener("click", () => {

            // Je retire la sélection sur tous les autres clubs
            document.querySelectorAll(".club-card")
                    .forEach(c => c.classList.remove("selected"));

            // J'ajoute la classe selected au club qu'on vient de cliquer
            card.classList.add("selected");

            // Je remplis le champ caché avec le code du club
            // (ce champ est envoyé dans le formulaire)
            document.getElementById("favorite_club").value = card.dataset.club;
        });
    });

    /* ============================================================
       CHANGEMENT D’ONGLETS SUR LA PAGE DES STATS
       ------------------------------------------------------------
       Ici je change d’affichage en fonction du bouton cliqué.
    ============================================================ */
    const tabs = document.querySelectorAll(".tab");
    const tables = document.querySelectorAll(".stats-table");

    if (tabs.length > 0) {

        tabs.forEach(button => {
            button.addEventListener("click", () => {

                // Retirer l’état "actif" de tous les onglets
                tabs.forEach(b => b.classList.remove("active"));
                button.classList.add("active");

                // Cacher tous les tableaux
                tables.forEach(t => t.classList.remove("active"));

                // Afficher celui qui correspond à l’onglet cliqué
                const tabId = button.dataset.tab;
                document.getElementById(tabId).classList.add("active");
            });
        });
    }
});


// ------------------------------------------------------------------
// Ceci sert à afficher ou cacher la navigation quand l’écran est petit.
// ==================================================================
document.addEventListener("DOMContentLoaded", () => {

    const nav = document.getElementById("mainNav");
    const toggle = document.getElementById("navToggle");

    if (toggle) {
        toggle.addEventListener("click", () => {
            nav.classList.toggle("open");
        });
    }
});
