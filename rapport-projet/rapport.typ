// Compilation (depuis la racine du dépôt) :
//   typst compile --root . --font-path fonts examples/exemple-rapport.typ

#import "../rapport-projet/template/template-ensisa.typ": *

// =============================================================================
// PAGE DE COUVERTURE
// =============================================================================

#page-couverture(
  titre: "Projet - Gestionnaire de projets collaboratif",
  sous-titre: "Conception et développement d'une application web inspirée de Trello",
  matiere: "Programmation Web",
  auteurs: (
    "SANCHEZ-VARAS-LECLERCQ Maxence",
    "LEBON Johan",
    "DOUET Celestin",
  ),
  encadrants: (
    "M. THIEBAUT Victor",
  ),
  formation: "ENSISA — Informatique et Réseaux, 1e année",
  annee-universitaire: "2026-2027",
  date: "Décembre 2026",
  style: "moderne",
)

// =============================================================================
// CONFIGURATION DU DOCUMENT
// =============================================================================

#show: rapport.with(
  titre: "Conception et développement d'une application web inspirée de Trello",
  auteurs: ("Maxence Sanchez", "Johan Lebon", "Celestin Douet"),
  date: datetime.today(),
  lang: "fr",
)

// =============================================================================
// INTRODUCTION
// =============================================================================

= Introduction

== Lien de notre application

== Lien github de notre projet

== Objectif / Résumé

Nous avons eu l'idée de conceptionner une application web de gestions de projets collaboratif inspirée de Trello.
Le but est de faire en sorte qu'un groupe comme le nôtre, puisse gerer leurs projets en déléguant a chacun des taches spécifiques.

// =============================================================================
// LISTE DES FONCTIONNALITES
// =============================================================================

= Liste des fonctionnalités

== Fonctionnalités JavaScript

=== Thème clair / sombre

- *Développé par :* Johan

- *Comment :* le bouton ajoute ou retire la classe `light` sur la balise `<html>` et le choix est mémorisé dans le `localStorage`.
  La page Préférences permet aussi de choisir le thème avec deux boutons : `data-theme`
  qui indique le thème de chaque bouton, et `updateTheme` qui active celui qui
  correspond au thème actuel.

```javascript
// Bouton de changement de thème (soleil / lune)
const bouton = document.getElementById("toggleTheme");
const html = document.documentElement;

if (localStorage.getItem("theme") === "light") {
    html.classList.add("light");
}

function toggleTheme() {
    if (html.classList.toggle("light")) {
        localStorage.setItem("theme", "light");
    } else {
        localStorage.setItem("theme", "dark");
    }
    updateTheme();
}

bouton?.addEventListener("click", toggleTheme);

// Choix du thème dans la page Préférences
const boutonTheme = document.querySelectorAll(".theme-choice-inline");

function updateTheme() {
    const currentTheme = html.classList.contains("light") ? "light" : "dark";

    boutonTheme.forEach(bouton => {
        bouton.classList.toggle("active", bouton.dataset.theme === currentTheme);
    });
}

boutonTheme.forEach(bouton => {
    bouton.addEventListener("click", () => {
        if (bouton.dataset.theme === "light") {
            html.classList.add("light");
        } else {
            html.classList.remove("light");
        }
        localStorage.setItem("theme", bouton.dataset.theme);
        updateTheme();
    });
});

updateTheme();
```

- *Limites :* le choix du thème est stocké dans le navigateur, pas dans le compte.
  Si l'utilisateur se connecte sur un autre appareil, le thème ne sera pas conservé.

- *Problèmes :* au moment de coder ces fonctions, une erreur dans une autre partie du script
  bloquait tout le code qui suivait : `getElementById` renvoyait `null` sur les pages où
  l'élément n'existe pas, et appeler `addEventListener` sur `null` provoquait une erreur.
  Pour corriger, j'ai ajouté l'opérateur `?.`, qui n'appelle la méthode que si l'élément existe.

#figure(
  image("../rapport-projet/img/theme-clair.png", width: 80%),
  caption: [Page profil en thème clair],
)

#figure(
  image("../rapport-projet/img/theme-sombre.png", width: 80%),
  caption: [Page profil en thème sombre],
)





// =============================================================================
// PAGE FINALE
// =============================================================================

#page-finale(
  logo-centre: image("../rapport-projet/img/logo_ensisa.png"),
  logo-ecole: none,
  nom: "Maxence | Johan | Celestin",
  adresse: "ENSISA — 12 rue des Frères Lumière, 68093 Mulhouse",
)