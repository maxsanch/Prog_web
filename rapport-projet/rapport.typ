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

- *Limites :* le choix du thème est stocké dans le navigateur, pas dans le compte.
  Si l'utilisateur se connecte sur un autre appareil, le thème ne sera pas conservé.

- *Problèmes :* au moment de coder ces fonctions, une erreur dans une autre partie du script
  bloquait tout le code qui suivait : `getElementById` renvoyait `null` sur les pages où
  l'élément n'existe pas, et appeler `addEventListener` sur `null` provoquait une erreur.
  Pour corriger, j'ai ajouté l'opérateur `?.`, qui n'appelle la méthode que si l'élément existe.

#figure(
  image("./img/theme-clair.png", width: 80%),
  caption: [Page profil en thème clair],
)

#figure(
  image("./img/theme-sombre.png", width: 80%),
  caption: [Page profil en thème sombre],
)

=== Vérification du mot de passe à l'inscription et à la modification

- *Développé par :* Johan

- *Comment :* à chaque caractère tapé, le mot de passe est testé avec des expressions
  régulières (12 caractères, majuscule, minuscule, chiffre, caractère spécial) ; chaque
  règle respectée passe en vert.

- *Limites :* C'est juste une aide visuelle la vérification est contournable, il suffit de désactiver coter serveur la vérification.
  Mais les mêmes règles sont vérifiées côté serveur par Django.

- *Problèmes :* plusieurs champs portaient le même `id`, le script écoutait donc le mauvais
  champ ; j'ai attribué à chaque champ un identifiant unique.

#figure(
  stack(
    spacing: 10pt,
    image("img/checklist-mdp.png", width: 90%),
    image("img/checklist-mdp-norespect.png", width: 90%),
  ),
  caption: [Règles du mot de passe respectées (en haut) et non respectées (en bas)],
)

=== Ajouter une photo de profil (envoi automatique)

- *Développé par :* Johan

- *Comment :* le bouton « Changer la photo » ouvre la fenêtre de choix de fichier.
  Dès qu'une image est sélectionnée, le formulaire est envoyé automatiquement au serveur,
  sans avoir à cliquer sur un bouton « Enregistrer ».

- *Limites :* il n'y a pas d'aperçu de l'image avant l'envoi du fichier : on ne peut pas
  vérifier ou recadrer la photo avant qu'elle soit enregistrée.

- *Problèmes :* l'écouteur d'événement était d'abord placé à l'intérieur de la fonction
  qu'il devait déclencher, donc il n'était jamais activé ; il a été déplacé en dehors.

#figure(
  image("img/changer-photo.png", width: 80%),
  caption: [Bouton de changement de la photo de profil],
)

== Fonctionnalités Django

=== Sécurité des mots de passe

- *Développé par :* Johan

- *Comment :* j'ai configuré les validateurs de Django et créé un validateur personnalisé
  pour imposer 12 caractères, une majuscule, une minuscule, un chiffre et un caractère
  spécial, avec un mot de passe enregistré hashé en base de données.

- *Limites :* il n'y a pas de limitation du nombre de tentatives de connexion : une personne
  peut essayer de nombreux mots de passe à la suite.

- *Problèmes :* le validateur qui compare le mot de passe aux informations de l'utilisateur
  ne fonctionne pas pleinement, car il est prévu pour le modèle d'utilisateur de Django et
  non pour notre modèle `Utilisateur`.

#figure(
  image("img/changer-photo.png", width: 80%), //A CHANGER
  caption: [Message d'erreur pour un mot de passe trop faible à l'inscription],
)

// =============================================================================
// PAGE FINALE
// =============================================================================

#page-finale(
  logo-centre: image("./img/logo_ensisa.png"),
  logo-ecole: none,
  nom: "Maxence | Johan | Celestin",
  adresse: "ENSISA — 12 rue des Frères Lumière, 68093 Mulhouse",
)