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

///////////////////////
// THEME CLAIR, SOMBRE
///////////////////////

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

///////////////////////
// OUVERTURE ET FERMETURE DES FORMULAIRES ET LISTE D'UTILISATEURS
///////////////////////

=== Ouverture et fermeture des formulaires et liste d'utilisateurs

- *Développé par :* Maxence

- *Comment :* Cliquez sur les boutons "créer xxx"
  J'ai relié tout les boutons a une fonction commune  permettant d'ouvrir tout les formulaires d'édition. Pour les autres formulaire, j'ai, au cas par cas les différents IDs que j'avais fixés pour ouvrir un formularie corrspondant avec un autre ID.
  Pour la fermeture, j'ai simplement relié un écouteur d'événement qui, lors du clic sur la crois OU la div classe cache, tout les éléments ayant la classe formulaireTableaux ou cache se ferment.

- *Limites :* la pop up affichée bloque la navigation du site, c'est un choix qui permet de concentrer l'attention de l'utilisateur sur ce que l'on souhaite montrer

- *Difficultés :* je n'ai pas reussi à trouver un moyen de tout rationnaliser pour tout ouvrir avec la même fonction ce qui crée ds fonction très similaires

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

- *Comment :* à chaque caractère tapé, le mot de passe est testé avec des expressions
  régulières (12 caractères, majuscule, minuscule, chiffre, caractère spécial) ; chaque
  règle respectée passe en vert.

- *Limites :* C'est juste une aide visuelle la vérification est contournable en désactivant le javasvcript.

- *Problèmes :* au moment de coder la fonction j'avais plusieurs champs portaient le même `id`, le script écoutait donc le mauvais
  champ ; j'ai attribué à chaque champ un identifiant unique.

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

- *Comment :* cliquez sur une icone de crayon
  Grace au data-types en HTML, j'ai pu placer les différents éléments à récupérer pour que lors de l'ouverture de mon formulaire les données déjà renseignées dans la carte soient préremplies dans les champs du formulaire afin d'offrire une meilleure experience utilisateure.

- *Difficultés :* J'ai mis beaucoup de temps à trouver la ssolution des datas types, au début, je cherchais un moyen de transmettre à mon JS les données envoyées par django, j'ai finalement ocnlu que le plus simple était de renseigner dans le data type du bouton cliqué les informations que je souhaitais.

- *Limites :* cela implique de dvoir charger un peu plus la page en terme de HTML

#figure(
  image("../rapport-projet/img/edition.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// GERE LE DRAG AND DROP
///////////////////////

=== Gérer le drag and drop

- *Développé par :* Maxence

- *Comment :* Cliquez sur une carte et déplacez la vers une autre catégorie
  Utilisation ds éléments de drag and drop de JS pour déplaceer les carts et envoyer une requête a notre serveur

- *Difficultés :* J'ai eu des difficultés à comprendre le fonctionnement des événements dragstart, dragover et drop. par la suite, trouver comment envoyer des donénes au server était une autre difficultée, fetch semblait être la solution la plus adaptée a mon besoin pour ne pas avoir à actualiser la page.
  Le fetch était également une difficultée car il était plus délicat à comprendre que le javascript vu jusqu'à présent

- *Limites :* le drag and drop peut être moins pratique pour des utilisateurs sur téléphone ou naviguant sans souris

#figure(
  image("../rapport-projet/img/drag.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// GERER LE TRANSFERT ET L'ACTUALISATION EN DIRECT
///////////////////////

=== Gérer le transfert et l'actualisation en directe (déplacement de cartes)

- *Développé par :* Maxence

- *Comment :* Grace aux technologies des websocket, j'ai pu mettre un écouteur d'événement en javascript permettant d'attendre une raponse du serveur, lors de cette dernière, j'ai pu actualiser la position de la carte chez les différents clients

- *Difficultés :* J'ai eu des difficultés à comprendre le fonctionnement des web socket ce qui m'a valu plusieur heures, cependant, j'ai finalment réussi a l'implémenter sur le déplacement des cartes.

- *Limites :* le déplacement en directe ne concerne que le déplacement de cart eet non la création ou la création de catégories, due a un manque de temps pour tout implémenter.

///////////////////////
// FERMER LE POP UP DES MESSAGES
///////////////////////

=== Fermer la pop up des messages

- *Développé par :* Maxence

- *Comment :* Cliquez sur la croix lors-ce que la pop up après une action réussie apparait
  Utilisation ds même principes que pou la feermeture des formulaires, ajout d'une classe cachant la pop up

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

- *Difficultés :* J'ai dû adapter le comportement du menu pour qu'il puisse être ouvert et fermé sans perturber la mise en page du reste de l'application, notamment sur les écrans de téléphone ou j'ai du fair l'inverse.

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

=== Ajouter une photo de profil (envoi automatique)

- *Développé par :* Johan

- *Comment :* le bouton « Changer la photo » ouvre la fenêtre de choix de fichier.
  Dès qu'une image est sélectionnée, le formulaire est envoyé automatiquement au serveur,
  sans avoir à cliquer sur un bouton « Enregistrer ».

- *Limites :* L'image est directement uploadée et enregistrée sans avoir la possibilité de la recadrer

- *Problèmes :* J'ai du regarder comment fonctionnait l'upload de photo avec Django
  ce qui ma pris un peu de temps avant de le faire fonctionner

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

- *Comment :* Depuis les formulaires de connexion et d'inscription, l'utilisateur peut créer un compte ou accéder à son compte existant. J'ai utilisé les urls pour récupérer les informations envoyées en post, j'ai également vérifié si l'utilisateur existe. j'ai également chiffré le mot de passe avec make_password avant d'être enregistré. Lors de la connexion, check_password permet de vérifier que le mot de passe correspond à celui enregistré.

- *Difficultés :* J'ai dû comprendre le fonctionnement du système de sessions afin de garder l'utilisateur connecté. Comme nous utilisons notre propre modèle : Utilisateur et non celui fourni par Django, j'ai dû mettre en place notre propre système de connexion et de récupération de l'utilisateur, j'ai trouvé cela plus instructif et cela nosu offrait plus de libertée créative.

- *Limites :* Notre système d'authentification est indépendant du système natif de Django. Nous ne bénéficions donc pas automatiquement de toutes ses fonctionnalités, notamment la gestion native des permissions/utilisateurs.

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

- *Comment :* j'ai configuré les validateurs de Django et créé un validateur personnalisé
  pour imposer 12 caractères, une majuscule, une minuscule, un chiffre et un caractère
  spécial, avec un mot de passe enregistré hashé en base de données.

- *Limites :* il n'y a pas de limitation du nombre de tentatives de connexion : une personne
  peut essayer de nombreux mots de passe à la suite.

- *Problèmes :* le validateur qui compare le mot de passe aux informations de l'utilisateur
  ne fonctionne pas pleinement, car il est prévu pour le modèle d'utilisateur de Django et
  nous avons créer et utiliser notre propre modèle 'utilisateur'.

#figure(
  image("img/erreur-mdp-inscription.png", width: 80%),
  caption: [Message d'erreur pour un mot de passe trop faible à l'inscription],
)

///////////////////////
// GESTION DES SESSIONS
///////////////////////

=== Gestion des sessions et de la déconnexion

- *Développé par :* Maxence

- *Comment :* Après une connexion réussie, l'identifiant de l'utilisateur est enregistré dans une session request.session['user_id']. Cela permet de conserver son identité entre les différentes pages sans se reconnecter à chaque fois. J'ai également créé une fonction get_current_user qui permet de récupérer facilement l'utilisateur connecté à partir de son identifiant. Pour la déconnexion, request.session.flush() permet de supprimer les données de session.

- *Difficultés :* J'ai dû comprendre comment fonctionnaient les sessions avec Django, étant a l'origine habitué a PHP. Il fallait également éviter de devoir refaire la même vérification dans chacune des vues.

- *Limites :* Nous utilisons uniquement l'identifiant de l'utilisateur. Je dois donc re verifier a chaque fois les informations d'un utilisateur entre chaque page, mais j'ai trouvé cela plsu sécuritaire.

#figure(
  image("../rapport-projet/img/deconnexion.png", width: 80%),
  caption: [Formulaire d'édition],
)

///////////////////////
// CREATION ET GESTION + SUPPRESSION DES TABLEAUX
///////////////////////

=== Création et gestion + suppression des tableaux

- *Développé par :* Maxence

- *Comment :* J'ai créé plusieurs urls et views permettant de créer, modifier et supprimer des tableaux. Lors de la création, les informations du formulaire sont récupérées avec request.POST.get() puis enregistrées dans la base de données grâce à objects.create(). Une entrée est également créée dans la table Membership afin de lier automatiquement le créateur au tableau avec le rôle administrateur. Pour la modification et la suppression, je vérifie que l'utilisateur est bien membre du tableau et qu'il possède le rôle administrateur.

- *Difficultés :* La relation many to many était plus difficile à comprendre au début, car les relation eet quel "related name" appeller n'était pas d'emblée intuitif pour moi

- *Limites :* En raison de manque de temps, la gestion des tableau est concentrée sur l'essentiel et non des fonctionnalitées très poussées (archivage par exemple)

///////////////////////
// CREATION ET GESTION DES CATEGORIES
///////////////////////

=== Création et gestion des catégories

- *Développé par :* Maxence

- *Comment :* Les catégories sont directement associées à un tableau. Lors de leur création, je récupère le tableau concerné et vérifie que l'utilisateur appartiens bien au tableau. Je crée ensuite une nouvelle catégorie en renseignant son nom, sa description, son créateur et son tableau. J'ai également développé les fonctions permettant de modifier et de supprimer les catégories. La modification ET la suppression sont réservées aux administrateurs du tableau.

- *Difficultés :* La principale difficulté était de bien gérer les relations entre les catégories et les tableaux, en effet, lors de la création du modèle il a fallu que je pense a cette relation en 1 tableau pour n catégories. Il fallait notamment s'assurer qu'une catégorie soit toujours associée au bon tableau et qu'un utilisateur ne puisse pas intervenir sur les catégories d'un autre tableau pour des raisons de cyber sécurité.

- *Limites :* Les catégories ne peuvent être gérées que de manière assez classique : création, modification et suppression. Une amélioration future pourrait etre le changement d'ordre des catégories dans le même style que le drag and drop des cartes en renseignant peut etre une ligne ID d'ordre dans la table des catégories.

///////////////////////
// CREATION ET GESTION DES CARTES
///////////////////////

=== Création et gestion des cartes

- *Développé par :* Maxence

- *Comment :* fonctions createNewCard CardDeletion et editCard : Les cartes sont associées à une catégorie et possèdent un créateur. Lors de leur création, la fonction récupère les informations du formulaire et les enregistre dans la base de données. J'ai également ajouté la possibilité d'associer plusieurs collaborateurs à une carte grâce à une relation many to many entre les utilisateurs et les cartes : je récupère la liste des identifiants envoyés par le formulaire avec request.POST.getlist(), puis je vérifie que les utilisateurs sélectionnés appartiennent bien au tableau avant de les associer.

- *Difficultés :* La gestion des collaborateurs a été une difficulté supplémentaire. il s'agissait également d'un many to many mais étant un peu différent du premier, il a fallu s'adapter et trouver comment cela fonctionnait. J'ai notamment utilisé getlist() pour récupérer plusieurs valeurs provenant d'un même formulaire, puis set() pour enregistrer les associations dans la base de données.

- *Limites :* Les cartes restent relativement simples et ne proposent pas encore certaines fonctionnalités que l'on pourrait retrouver sur des outils plus avancés, comme les dates limites, les pièces jointes ou les commentaires, ces fonctions étaient bien plus longues à implémenter.

///////////////////////
// GESTION DES MEMBRES
///////////////////////

=== Gestion des membres et des permissions

- *Développé par :* Maxence

- *Comment :* J'ai créé une fonction permettant à plusieurs utilisateurs de travailler sur un même tableau. La table Membership fait le lien entre un utilisateur et un tableau et permet de lui attribuer un rôle : administrateur ou utilisateur. J'ai égalmeent développé les fonctions permettant d'ajouter un membre à un tableau, de le retirer, de quitter un tableau ou encore de promouvoir un utilisateur au rang d'administrateur si on st administrateur soi même. La fonction is_admin_tab permet de vérifier facilement si un utilisateur possède les droits d'administration sur un tableau.

- *Difficultés :* Jai du faire très attentions au notions de sécurité pour éviter toute action quo pourrait promouvoir a mauvaise personne.

- *Limites :* Nous n'avons développé que deux niveaux de droits, nous aurions pu en créer plus avec plus de temps.


///////////////////////
// COMMUNICATION EN TEMPS REEL AVEC DJANGO CHANNELS
///////////////////////

=== Communication en temps réel avec Django Channels

- *Développé par :* Maxence

- *Comment :* En complément du JavaScript, j'ai utilisé Django Channels pour gérer les connexions WebSocket côté serveur. Lorsqu'un utilisateur se connecte à un tableau, le Consumer vérifie son identité et son appartenance au tableau avant de l'ajouter à un groupe correspondant. Lorsqu'une carte est déplacée, la vue `changeCategory` enregistre sa nouvelle catégorie dans la base de données puis envoie un événement au groupe WebSocket du tableau. Les autres utilisateurs connectés reçoivent alors les informations nécessaires pour actualiser leur affichage sans recharger la page.

- *Difficultés :* J'ai eu beaucoup de difficultés à comprendre le fonctionnement des WebSockets et de Django Channels. Il fallait notamment comprendre la différence entre les vues Django classiques et les Consumers, ainsi que le fonctionnement des groupes de communication. La gestion de l'asynchrone avec async, await et async_to_sync a également demandé un temps d'adaptation.

- *Limites :* La communication en temps réel est actuellement limitée au déplacement des cartes. Les créations, suppressions et modifications des autres éléments ne sont pas encore synchronisées automatiquement entre les différents utilisateurs.


// =============================================================================
// PAGE FINALE
// =============================================================================

#page-finale(
  logo-centre: image("./img/logo_ensisa.png"),
  logo-ecole: none,
  nom: "Maxence | Johan | Celestin",
  adresse: "ENSISA — 12 rue des Frères Lumière, 68093 Mulhouse",
)