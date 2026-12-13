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

#show link: set text(fill: blue)

// =============================================================================
// INTRODUCTION
// =============================================================================

= Introduction

== Lien de notre application

Notre application est accessible à l'adresse suivante : #link("https://maxence1712.alwaysdata.net")[https://maxence1712.alwaysdata.net].

== Lien github de notre projet

Le code source du projet est disponible sur notre dépôt #link("https://github.com/maxsanch/Prog_web")[GitHub].

== Objectif / Résumé

Nous avons eu l'idée de concevoir une application web de gestion de projets collaborative, inspirée de Trello.
Le but est qu'un groupe comme le nôtre puisse gérer ses projets en attribuant à chacun des tâches précises.

== Compte pré défini

Vous pouvez accéder à un compte avec des tableaux déjà créés et des utilisateurs ajoutés pour tester les fonctionnalités de suppression.

(pour la version locale uniquement, pour être propre, la version en ligne a une base de données vide)
Voici les logins : #link("compte.administrateur@admin.com")
mot de passe : Adm1nistrateur&

// =============================================================================
// LISTE DES FONCTIONNALITES
// =============================================================================

= Liste des fonctionnalités

== Fonctionnalités JavaScript

///////////////////////
// THEME CLAIR, SOMBRE
///////////////////////

=== Thème clair / sombre

- *Développé par :* Johan

- *Comment :* le bouton du thème clair/sombre ajoute ou retire la classe `light` sur la balise `<html>`,
  et je garde le choix dans le `localStorage`. Dans Préférences, on peut aussi choisir
  directement le thème avec deux boutons.

- *Limites :* le thème est gardé dans le navigateur et pas dans le compte, donc si on se
  connecte sur un autre appareil, on retrouve le thème par défaut.

- *Problèmes :* une erreur dans une autre partie du script bloquait tout le code qui suivait,
  parce que `getElementById` renvoyait `null` sur les pages où l'élément n'existe pas.
  J'ai réglé ça avec l'opérateur `?.`, qui n'appelle la méthode que si l'élément existe.

#figure(
  image("./img/theme-clair.png", width: 80%),
  caption: [Page profil en thème clair],
)

#figure(
  image("./img/theme-sombre.png", width: 80%),
  caption: [Page profil en thème sombre],
)

///////////////////////
// OUVERTURE ET FERMETURE DES FORMULAIRES ET LISTE D'UTILISATEURS
///////////////////////

=== Ouverture et fermeture des formulaires et liste d'utilisateurs

- *Développé par :* Maxence

- *Comment :* Cliquez sur les boutons "créer xxx"
  J'ai relié tous les boutons à une fonction commune permettant d'ouvrir tous les formulaires d'édition. Pour les autres formulaires, j'ai, au cas par cas, utilisé les différents IDs que j'avais fixés pour ouvrir un formulaire correspondant avec un autre ID.
  Pour la fermeture, j'ai simplement relié un écouteur d'événement qui, lors du clic sur la croix OU la div de classe cache, ferme tous les éléments ayant la classe formulaireTableaux ou cache.

- *Limites :* La pop-up affichée bloque la navigation du site, c'est un choix qui permet de concentrer l'attention de l'utilisateur sur ce que l'on souhaite montrer.

- *Difficultés :* Je n'ai pas réussi à trouver un moyen de tout rationaliser pour tout ouvrir avec la même fonction, ce qui crée des fonctions très similaires.

#figure(
  image("../rapport-projet/img/m1.png", width: 80%),
  caption: [Formulaire fermé],
)

#figure(
  image("../rapport-projet/img/m2.png", width: 80%),
  caption: [Formulaire ouvert],
)

///////////////////////
// VERIFICATION DU MOT DE PASSE A L'INSCRIPTION ET A LA MODIFICATION
///////////////////////

=== Vérification du mot de passe à l'inscription et à la modification

- *Développé par :* Johan

- *Comment :* à chaque caractère tapé, je teste le mot de passe avec des expressions
  régulières (12 caractères, majuscule, minuscule, chiffre, caractère spécial), et chaque
  règle respectée passe en vert.

- *Limites :* c'est seulement une aide visuelle, on peut la contourner en désactivant le
  JavaScript.

- *Problèmes :* plusieurs champs avaient le même `id`, donc le script écoutait le mauvais
  champ. J'ai donné un identifiant différent à chaque champ pour la vérification.

#figure(
  stack(
    spacing: 10pt,
    image("img/checklist-mdp.png", width: 90%),
    image("img/checklist-mdp-norespect.png", width: 90%),
  ),
  caption: [Règles du mot de passe respectées (en haut) et non respectées (en bas)],
)

///////////////////////
// GERER L'EDITION DES CARTES
///////////////////////

=== Gérer l'édition de cartes

- *Développé par :* Maxence

- *Comment :* Cliquez sur une icône de crayon
  Grâce aux data-types en HTML, j'ai pu placer les différents éléments à récupérer pour que, lors de l'ouverture de mon formulaire, les données déjà renseignées dans la carte soient préremplies dans les champs du formulaire afin d'offrir une meilleure expérience utilisateur.

- *Difficultés :* J'ai mis beaucoup de temps à trouver la solution des data-types. Au début, je cherchais un moyen de transmettre à mon JS les données envoyées par Django. J'ai finalement conclu que le plus simple était de renseigner, dans le data-type du bouton cliqué, les informations que je souhaitais.

- *Limites :* Cela implique de devoir charger un peu plus la page en termes de HTML.

#figure(
  image("../rapport-projet/img/edition.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// GERE LE DRAG AND DROP
///////////////////////

=== Gérer le drag and drop

- *Développé par :* Maxence

- *Comment :* Cliquez sur une carte et déplacez-la vers une autre catégorie
  Utilisation des éléments de drag and drop de JS pour déplacer les cartes et envoyer une requête à notre serveur.

- *Difficultés :* J'ai eu des difficultés à comprendre le fonctionnement des événements dragstart, dragover et drop. Par la suite, trouver comment envoyer des données au serveur était une autre difficulté. Fetch semblait être la solution la plus adaptée à mon besoin pour ne pas avoir à actualiser la page.
  Le fetch était également une difficulté, car il était plus délicat à comprendre que le JavaScript vu jusqu'à présent.

- *Limites :* Le drag and drop peut être moins pratique pour des utilisateurs sur téléphone ou naviguant sans souris.

#figure(
  image("../rapport-projet/img/drag.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// GERER LE TRANSFERT ET L'ACTUALISATION EN DIRECT
///////////////////////

=== Gérer le transfert et l'actualisation en directe (déplacement de cartes)

- *Développé par :* Maxence

- *Comment :* Grâce aux technologies des WebSockets, j'ai pu mettre un écouteur d'événement en JavaScript permettant d'attendre une réponse du serveur. Lors de cette dernière, j'ai pu actualiser la position de la carte chez les différents clients.

- *Difficultés :* J'ai eu des difficultés à comprendre le fonctionnement des WebSockets, ce qui m'a valu plusieurs heures. Cependant, j'ai finalement réussi à l'implémenter sur le déplacement des cartes.

- *Limites :* Le déplacement en direct ne concerne que le déplacement des cartes et non la création ou la suppression de catégories, faute de temps pour tout implémenter.

///////////////////////
// FERMER LE POP UP DES MESSAGES
///////////////////////

=== Fermer la pop up des messages

- *Développé par :* Maxence

- *Comment :* Cliquez sur la croix lorsque la pop-up apparaît après une action réussie.
  Utilisation des mêmes principes que pour la fermeture des formulaires : ajout d'une classe cachant la pop-up.

#figure(
  image("../rapport-projet/img/popUp.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// GERER L'OUVERTURE ET LA FERMETURE DU MENU LATERAL
///////////////////////

=== Gérer l'ouverture et la fermeture du menu latéral

- *Développé par :* Maxence

- *Comment :* Cliquez sur la petite icône menu hamburger située dans le menu.
  J'ai utilisé un écouteur d'événement JavaScript pour détecter le clic. Celui-ci déclenche une fonction qui ajoute ou retire la classe "menu-closed" sur la page. Cette classe permet de modifier l'affichage du menu latéral en le masquant ou en le faisant réapparaître.

- *Difficultés :* J'ai dû adapter le comportement du menu pour qu'il puisse être ouvert et fermé sans perturber la mise en page du reste de l'application, notamment sur les écrans de téléphone où j'ai dû faire l'inverse.

- *Limites :* Le menu est uniquement contrôlable à l'aide de l'icône prévue à cet effet. Il pourrait être amélioré en permettant également sa fermeture lorsqu'on clique en dehors de celui-ci.

#figure(
  image("../rapport-projet/img/menu1.png", width: 80%),
  caption: [Formulaire d'édition],
)
#figure(
  image("../rapport-projet/img/menu2.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// AJOUTER UNE PHOTO DE PROFIL
///////////////////////

=== Envoi automatique de la photo de profil

- *Développé par :* Johan

- *Comment :* le bouton « Changer la photo » ouvre la fenêtre de choix de fichier, et dès
  qu'une image est choisie, le formulaire part tout seul, sans bouton « Enregistrer ».

- *Limites :* la photo est envoyée directement, on ne peut pas la voir ni la recadrer avant.

#figure(
  image("img/changer-photo.png", width: 80%),
  caption: [Bouton de changement de la photo de profil],
)


== Fonctionnalités Django

///////////////////////
// GESTION DES CONNEXIONS ET INSCRIPTIONS
///////////////////////

=== Gestion des connexions et inscriptions

- *Développé par :* Maxence

- *Comment :* Depuis les formulaires de connexion et d'inscription, l'utilisateur peut créer un compte ou accéder à son compte existant. J'ai utilisé les URL pour récupérer les informations envoyées en POST. J'ai également vérifié si l'utilisateur existe et chiffré le mot de passe avec make_password avant qu'il soit enregistré. Lors de la connexion, check_password permet de vérifier que le mot de passe correspond à celui enregistré. Avant de créer un utilisateur, la fonction renvoie vers une fonction développée par Johan pour vérifier que le mot de passe est assez sécurisé.

- *Difficultés :* J'ai dû comprendre le fonctionnement du système de sessions afin de garder l'utilisateur connecté. Comme nous utilisons notre propre modèle : Utilisateur, et non celui fourni par Django, j'ai dû mettre en place notre propre système de connexion et de récupération de l'utilisateur. J'ai trouvé cela plus instructif et cela nous offrait plus de liberté créative.

- *Limites :* Notre système d'authentification est indépendant du système natif de Django. Nous ne bénéficions donc pas automatiquement de toutes ses fonctionnalités, notamment la gestion native des permissions et des utilisateurs.

#figure(
  image("../rapport-projet/img/connexion1.png", width: 80%),
  caption: [Formulaire d'édition],
)
#figure(
  image("../rapport-projet/img/connexion2.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// SECURITE DES MOTS DE PASSE
///////////////////////

=== Sécurité des mots de passe

- *Développé par :* Johan

- *Comment :* j'ai configuré les validateurs de Django et créé un validateur pour
  imposer 12 caractères, une majuscule, une minuscule, un chiffre et un caractère spécial.
  Les mots de passe sont enregistrés hashés.

- *Limites :* il n'y a pas de limite de tentatives de connexion, donc quelqu'un peut essayer
  plein de mots de passe à la suite.

- *Problèmes :* le validateur qui compare le mot de passe aux infos de l'utilisateur ne marche
  pas vraiment, parce qu'il est prévu pour le modèle de Django et qu'on a créé notre propre
  modèle `Utilisateur`.

#figure(
  image("img/erreur-mdp-inscription.png", width: 80%),
  caption: [Message d'erreur pour un mot de passe trop faible à l'inscription],
)

///////////////////////
// PAGE PROFIL
///////////////////////

=== Page profil et modification des informations

- *Développé par :* Johan

- *Comment :* la page pour modifier son profil est faite en plusieurs parties (Mon profil,
  Mot de passe, Préférences), et une fonction commune `get_profile_context` prépare
  les infos de la colonne de gauche. Dans « Mon profil », on peut changer son prénom, son nom
  et son email, et je vérifie que l'email n'est pas déjà pris par un autre compte.

- *Limites :* je ne vérifie pas côté serveur si les champs sont vides, et il n'y a pas de
  confirmation avant d'enregistrer les modifications.

#figure(
   image("img/profil.png", width: 80%),
   caption: [Modification des informations du profil],
)

///////////////////////
// CHANGEMENT DU MOT DE PASSE
///////////////////////

=== Changement du mot de passe

- *Développé par :* Johan

- *Comment :* avant d'enregistrer le nouveau mot de passe, je vérifie l'ancien, la
  confirmation, que le nouveau est différent de l'actuel et qu'il respecte les règles.

- *Limites :* il n'y a pas non plus de limite de tentatives sur l'ancien mot de passe, et on
  peut reprendre un mot de passe utilisé avant l'actuel, car l'historique n'est pas gardé.

- *Problèmes :* dans `urls.py`, j'appelais une mauvaise vue et ça faisait planter l'enregistrement.

#figure(
   image("img/passwd-change.png", width: 80%),
   caption: [Changement du mot de passe],
)

#figure(
   image("img/change-passwd.png", width: 80%),
   caption: [Mot de passe correctement changé],
)

///////////////////////
// PHOTO DE PROFIL
///////////////////////

=== Enregistrement de la photo de profil

- *Développé par :* Johan

- *Comment :* l'image est rangée dans le dossier `media/` du serveur et la base de données ne
  garde que son chemin. Avant, je vérifie qu'elle fait moins de 2 Mo et que c'est vraiment
  une image PNG ou JPEG. Sans photo, ce sont les initiales qui s'affichent.

- *Limites :* l'image n'est pas redimensionnée, donc une photo lourde est chargée en entier
  même pour un petit rond.

- *Problèmes :* j'ai dû regarder comment marche l'upload de fichiers avec Django, et j'ai
  découvert qu'il ne vérifie pas tout seul que le fichier est une vraie image, et qu'il
  faut utiliser Pillow pour la vérification de fichier.

#figure(
   image("img/photo-profil.png", width: 80%),
   caption: [Photo de profil affichée dans le menu],
)

///////////////////////
// SUPPRESSION DU COMPTE
///////////////////////

=== Suppression du compte

- *Développé par :* Johan

- *Comment :* le bouton « Supprimer mon compte » ouvre une fenêtre de confirmation
  qui demande le mot de passe. Une fois le mot de passe validé, je supprime les tableaux où
  l'utilisateur est seul, sa photo et son compte, puis je vide la session.

- *Limites :* à cause de la suppression en cascade, les catégories de l'utilisateur partent
  avec toutes leurs cartes, même celles des autres membres, et un tableau partagé peut se
  retrouver sans administrateur.

#figure(
   image("img/suppression-compte.png", width: 70%),
   caption: [Fenêtre de confirmation de la suppression du compte],
)

///////////////////////
// GESTION DES SESSIONS
///////////////////////

=== Gestion des sessions et de la déconnexion

- *Développé par :* Maxence

- *Comment :* Après une connexion réussie, l'identifiant de l'utilisateur est enregistré dans une session request.session['user_id']. Cela permet de conserver son identité entre les différentes pages sans se reconnecter à chaque fois. J'ai également créé une fonction get_current_user qui permet de récupérer facilement l'utilisateur connecté à partir de son identifiant. Pour la déconnexion, request.session.flush() permet de supprimer les données de session.

- *Difficultés :* J'ai dû comprendre comment fonctionnaient les sessions avec Django, étant à l'origine habitué à PHP. Il fallait également éviter de devoir refaire la même vérification dans chacune des vues.

- *Limites :* Nous utilisons uniquement l'identifiant de l'utilisateur. Je dois donc revérifier à chaque fois les informations d'un utilisateur entre chaque page, mais j'ai trouvé cela plus sécuritaire.
#figure(
  image("../rapport-projet/img/deconnexion.png", width: 80%),
  caption: [bouton d déconnexion],
)

///////////////////////
// CREATION ET GESTION + SUPPRESSION DES TABLEAUX
///////////////////////

=== Création et gestion + suppression des tableaux

- *Développé par :* Maxence

- *Comment :* J'ai créé plusieurs URLs et views permettant de créer, modifier et supprimer des tableaux.
  Lors de la création, les informations du formulaire sont récupérées avec request.POST.get() puis enregistrées dans la base de données grâce à objects.create(). Une entrée est également créée dans la table Membership afin de lier automatiquement le créateur au tableau avec le rôle administrateur. L'utilisateur est ensuite envoyé vers la page de son tableau.
  Pour la modification et la suppression, je vérifie que l'utilisateur est bien membre du tableau et qu'il possède le rôle administrateur. Si c'est le cas, le tableau est supprimé et un message est envoyé avec une redirection vers la vue de base des tableaux.

- *Difficultés :* La relation many to many était plus difficile à comprendre au début. Comprendre la relation et savoir quel "related name" appeler n'était pas d'emblée intuitif pour moi.
  Pour la suppression d'un tableau, j'ai dû faire attention à bien vérifier que l'utilisateur était administrateur, car avant cette vérification, une personne tapant la bonne URL pouvait supprimer un tableau qui n'était pas le sien.

- *Limites :* En raison du manque de temps, la gestion des tableaux est concentrée sur l'essentiel et non sur des fonctionnalités très poussées (archivage par exemple). Concernant la création, on ne peut pas ajouter des membres dès la création du tableau, il est alors nécessaire de le faire après l'ajout, ce qui est une petite limite. Concernant l'édition, cette dernière est limitée à l'édition du titre et de la description du tableau.

#figure(
  image("../rapport-projet/img/AjoutTableaux.png", width: 80%),
  caption: [Création du tableau],
)
#figure(
  image("../rapport-projet/img/DeletionTableaux.png", width: 80%),
  caption: [Bouton de suppression du tableau],
)
#figure(
  image("../rapport-projet/img/Editiontableaux.png", width: 80%),
  caption: [Tableau avant],
)
#figure(
  image("../rapport-projet/img/Editiontableaux2.png", width: 80%),
  caption: [Tableau après],
)

///////////////////////
// CREATION ET GESTION DES CATEGORIES
///////////////////////

=== Création et gestion des catégories

- *Développé par :* Maxence

- *Comment :* Pour ajouter une nouvelle catégorie, cliquez simplement sur le "+" dans le menu en haut à droite dans la vue des tableaux. Les catégories sont directement associées à un tableau. Lors de leur création, je récupère le tableau concerné et vérifie que l'utilisateur appartient bien au tableau. Je crée ensuite une nouvelle catégorie en renseignant son nom, sa description, son créateur et son tableau.
  J'ai également développé les fonctions permettant de modifier et de supprimer les catégories. La modification ET la suppression sont réservées aux administrateurs du tableau et ne sont visibles que s'ils sont bien administrateurs grâce à un if dans le template.

- *Difficultés :* La principale difficulté était de bien gérer les relations entre les catégories et les tableaux. En effet, lors de la création du modèle, il a fallu que je pense à cette relation : 1 tableau pour n catégories. Il fallait notamment s'assurer qu'une catégorie soit toujours associée au bon tableau et qu'un utilisateur ne puisse pas intervenir sur les catégories d'un autre tableau pour des raisons de cybersécurité.

- *Limites :* Les catégories ne peuvent être gérées que de manière assez classique : création, modification et suppression. Une amélioration future pourrait être le changement d'ordre des catégories dans le même style que le drag and drop des cartes, en renseignant peut-être une ligne ID d'ordre dans la table des catégories.

#figure(
  image("../rapport-projet/img/AjoutCategorie.png", width: 80%),
  caption: [Création d'une catégorie],
)
#figure(
  image("../rapport-projet/img/DeletionCategorie.png", width: 80%),
  caption: [Bouton de suppression des catégorie],
)
#figure(
  image("../rapport-projet/img/EditionCategorie.png", width: 80%),
  caption: [édition d'une catégorie avant],
)
#figure(
  image("../rapport-projet/img/EditionCategorie2.png", width: 80%),
  caption: [édition d'une catégorie après],
)

///////////////////////
// CREATION ET GESTION DES CARTES
///////////////////////

=== Création et gestion des cartes

- *Développé par :* Maxence

- *Comment :* Pour ajouter une carte, le bouton "créer une carte" permet d'ouvrir le formulaire utilisé pour cela. Les fonctions de la view utilisées sont createNewCard, CardDeletion et editCard. Les cartes sont associées à une catégorie et possèdent un créateur. Lors de leur création, la fonction récupère les informations du formulaire et les enregistre dans la base de données.
  J'ai également ajouté la possibilité d'associer plusieurs collaborateurs à une carte grâce à une relation many to many entre les utilisateurs et les cartes : je récupère la liste des identifiants envoyés par le formulaire avec request.POST.getlist(), puis je vérifie que les utilisateurs sélectionnés appartiennent bien au tableau avant de les associer.
  Enfin, les options pour supprimer ainsi que modifier une carte sont relativement similaires à celles des tableaux et des catégories.

- *Difficultés :* La gestion des collaborateurs a été une difficulté supplémentaire. Il s'agissait également d'un many to many, mais étant un peu différent du premier, il a fallu s'adapter et trouver comment cela fonctionnait. J'ai notamment utilisé getlist() pour récupérer plusieurs valeurs provenant d'un même formulaire, puis set() pour enregistrer les associations dans la base de données.

- *Limites :* Les cartes restent relativement simples et ne proposent pas encore certaines fonctionnalités que l'on pourrait retrouver sur des outils plus avancés, comme les dates limites, les pièces jointes ou les commentaires. Ces fonctions étaient bien plus longues à implémenter.

#figure(
  image("../rapport-projet/img/AjoutCard.png", width: 80%),
  caption: [Création d'une carte],
)
#figure(
  image("../rapport-projet/img/DeletionCard.png", width: 80%),
  caption: [Bouton de suppression des cartes],
)
#figure(
  image("../rapport-projet/img/EditionCard.png", width: 80%),
  caption: [édition de carte avant],
)
#figure(
  image("../rapport-projet/img/EditionCard2.png", width: 80%),
  caption: [édition de carte après],
)

///////////////////////
// GESTION DES MEMBRES
///////////////////////

=== Gestion des membres et des permissions

- *Développé par :* Maxence

- *Comment :* J'ai créé une fonction permettant à plusieurs utilisateurs de travailler sur un même tableau.
  Pour supprimer un utilisateur, il faut vous rendre dans l'icône avec deux silhouettes, puis cliquer sur l'icône de poubelle. Pour les promouvoir, cliquez sur l'icône de silhouette jaune. Enfin, pour ajouter un membre au tableau, l'icône de silhouette avec un "+" permet de rentrer le mail d'un utilisateur.
  La table Membership fait le lien entre un utilisateur et un tableau et permet de lui attribuer un rôle : administrateur ou utilisateur.
  La vue permettant d'ajouter des utilisateurs, addmembers, possède dans un premier temps une vérification permettant d'assurer que l'administrateur est la personne qui essaie d'ajouter un membre. Ensuite, une vérification permettant de vérifier l'existence de l'utilisateur est faite. Enfin, ce dernier est ajouté s'il existe. Des messages d'erreur ou de réussite sont envoyés en fonction de l'issue de la fonction.
  Pour que les administrateurs puissent garder le contrôle du tableau, j'ai également développé les fonctions permettant d'ajouter un membre à un tableau, de le retirer, de quitter un tableau ou encore de promouvoir un utilisateur au rang d'administrateur si on est administrateur soi-même.
  La fonction is_admin_tab permet de vérifier facilement si un utilisateur possède les droits d'administration sur un tableau.

- *Difficultés :* J'ai dû faire très attention aux notions de sécurité pour éviter toute action qui pourrait promouvoir la mauvaise personne ou permettre aux utilisateurs de s'auto-promouvoir. Cela a été évité grâce à de multiples vérifications dans les différentes vues.

- *Limites :* Nous n'avons développé que deux niveaux de droits. Nous aurions pu en créer plus avec davantage de temps.

#figure(
  image("../rapport-projet/img/addUser.png", width: 80%),
  caption: [Ajout d'un utilisateur],
)
#figure(
  image("../rapport-projet/img/failUser.png", width: 80%),
  caption: [Ajout d'un utilisateur - echec],
)
#figure(
  image("../rapport-projet/img/successUser.png", width: 80%),
  caption: [Ajout d'un utilisateur - reussite],
)
#figure(
  image("../rapport-projet/img/editordelete.png", width: 80%),
  caption: [Promotion et suppression des utilisateurs],
)

///////////////////////
// COMMUNICATION EN TEMPS REEL AVEC DJANGO CHANNELS
///////////////////////

=== Communication en temps réel avec Django Channels

- *Développé par :* Maxence

- *Comment :* En complément du JavaScript, j'ai utilisé Django Channels pour gérer les connexions WebSocket côté serveur.
  Lorsqu'un utilisateur se connecte à un tableau, le Consumer vérifie son identité et son appartenance au tableau avant de l'ajouter à un groupe correspondant. Lorsqu'une carte est déplacée, la vue `changeCategory` enregistre sa nouvelle catégorie dans la base de données puis envoie un événement au groupe WebSocket du tableau.
  Les autres utilisateurs connectés reçoivent alors les informations nécessaires pour actualiser leur affichage sans recharger la page.

- *Difficultés :* J'ai eu beaucoup de difficultés à comprendre le fonctionnement des WebSockets et de Django Channels.
  Il fallait notamment comprendre la différence entre les vues Django classiques et les Consumers, ainsi que le fonctionnement des groupes de communication. La gestion de l'asynchrone avec async, await et async_to_sync a également demandé un temps d'adaptation.

- *Limites :* La communication en temps réel est actuellement limitée au déplacement des cartes. Les créations, suppressions et modifications des autres éléments ne sont pas encore synchronisées automatiquement entre les différents utilisateurs.

=== Gestion de la deconnexion

- *Développé par :* Maxence

- *Comment :* Outre la suppression de page, il fallait pouvoir se déconnecter. J'ai alors ajouté un bouton pour se déconnecter. Celui-ci supprime la session en cours et renvoie vers la page d'accueil avec les liens de connexion.

#figure(
  image("../rapport-projet/img/decon.png", width: 80%),
  caption: [Bouton de deconnexion],
)

=== quitter un tableau

- *Développé par :* Maxence

- *Comment :* En plus de la suppression de tableaux, il était nécessaire de pouvoir également le quitter. Pour ce faire, j'ai réalisé une fonction similaire à la fonction de suppression de membres, mais pour soi-même. En cliquant sur le bouton rouge à côté des utilisateurs, vous pourrez alors quitter le tableau auquel vous êtes assigné.

- *Limites :* Ajouter une interface de confirmation aurait pu être un point supplémentaire à ajouter afin d'éviter une mauvaise manipulation.

#figure(
  image("../rapport-projet/img/decon.png", width: 80%),
  caption: [Bouton de deconnexion],
)

= Annexes

== Maquette MCD

La maquette MCD réalisé avant la réalisation du projet

#figure(
  image("./img/maquette-mcd.png", width: 80%),
  caption: [Maquette MCD du projet],
)

Le MCD final est un peu différent de ce qui était prévu de base, nous avons rajouté une liaison entre
les utilisateurs et les cartes en 'many to many' pour gérer les collaborateurs.

== Maquette Figma

#figure(
  image("./img/maquette-figma-sombre.png", width: 80%),
  caption: [Maquette Figma du projet en thème sombre],
)

#figure(
  image("./img/maquette-figma-clair.png", width: 80%),
  caption: [Maquette Figma du projet en thème clair],
)

#figure(
  image("./img/maquette-figma-profil.png", width: 80%),
  caption: [Maquette Figma du projet pour la personnalisation du profil],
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