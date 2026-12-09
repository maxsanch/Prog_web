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

== toggleTheme()

```javascript
// fonction du changement de theme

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
}
```

Fonction developpée par Johan.

Récuperer l'id de la classe toggleTheme et la balise html et au clic ajouter ou enlever la classe toggleTheme a la balise html




// =============================================================================
// PAGE FINALE
// =============================================================================

#page-finale(
  logo-centre: image("../rapport-projet/img/logo_ensisa.png"),
  logo-ecole: none,
  nom: "Maxence | Johan | Celestin",
  adresse: "ENSISA — 12 rue des Frères Lumière, 68093 Mulhouse",
)