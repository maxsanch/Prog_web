=== Gestion des connexions et inscriptions

- *Développé par :* Maxence

- *Comment :* Depuis les formulaires de connexion et d'inscription, l'utilisateur peut créer un compte ou accéder à son compte existant. J'ai utilisé les urls pour récupérer les informations envoyées en post, j'ai également vérifié si l'utilisateur existe et chiffré le mot de passe avec make_password avant d'être enregistré. Lors de la connexion, check_password permet de vérifier que le mot de passe correspond à celui enregistré. Avant de créer un utilisateur, la fonction renvoie vers une fonction développée par johan pour vérifier que le mot de passe est assé sécurisé.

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

=== Gestion des sessions et de la déconnexion

- *Développé par :* Maxence

- *Comment :* Après une connexion réussie, l'identifiant de l'utilisateur est enregistré dans une session request.session['user_id']. Cela permet de conserver son identité entre les différentes pages sans se reconnecter à chaque fois. J'ai également créé une fonction get_current_user qui permet de récupérer facilement l'utilisateur connecté à partir de son identifiant. Pour la déconnexion, request.session.flush() permet de supprimer les données de session.

- *Difficultés :* J'ai dû comprendre comment fonctionnaient les sessions avec Django, étant a l'origine habitué a PHP. Il fallait également éviter de devoir refaire la même vérification dans chacune des vues.

- *Limites :* Nous utilisons uniquement l'identifiant de l'utilisateur. Je dois donc re verifier a chaque fois les informations d'un utilisateur entre chaque page, mais j'ai trouvé cela plsu sécuritaire.

#figure(
  image("../rapport-projet/img/deconnexion.png", width: 80%),
  caption: [Formulaire d'édition],
)

=== Création et gestion + suppression des tableaux

- *Développé par :* Maxence

- *Comment :* J'ai créé plusieurs urls et views permettant de créer, modifier et supprimer des tableaux. 
  Lors de la création, les informations du formulaire sont récupérées avec request.POST.get() puis enregistrées dans la base de données grâce à objects.create(). Une entrée est également créée dans la table Membership afin de lier automatiquement le créateur au tableau avec le rôle administrateur, l'utilisateur est ensuite envoyé vers la page de son tableau.
  Pour la modification et la suppression, je vérifie que l'utilisateur est bien membre du tableau et qu'il possède le rôle administrateur, si c'est le cas, le tableau est supprimé et un message est envoyé avec une redirection vers la vue de base des tableaux.

- *Difficultés :* La relation many to many était plus difficile à comprendre au début, comprendre la relation et savoir quel "related name" appeller n'était pas d'emblée intuitif pour moi.
  Pour la suppression d'un tableau, j'ai du faier attention a bien vérifier que l'utilisateur était administrateur, car avant cette vérification, une personne tapant la bonne url pouvait supprimer un tableau qui n'était pas le sien

- *Limites :* En raison de manque de temps, la gestion des tableau est concentrée sur l'essentiel et non des fonctionnalitées très poussées (archivage par exemple). Concernant la création, on ne peut pas ajouter des membres dès la création du tableau, il est alors nécéssaire de le faire après l'ajout ce qui est une petite limite. Concernant l'édition, cette dernière est limitée a l'édition du titre et de la description du tableau.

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

=== Création et gestion des catégories

- *Développé par :* Maxence

- *Comment :* Pour ajouter une nouvelle catégorie cliquez simplement sur le "+" dans le menu en haut à droitee dans la vue des tableaux. Les catégories sont directement associées à un tableau. Lors de leur création, je récupère le tableau concerné et vérifie que l'utilisateur appartiens bien au tableau. Je crée ensuite une nouvelle catégorie en renseignant son nom, sa description, son créateur et son tableau.
  J'ai également développé les fonctions permettant de modifier et de supprimer les catégories. La modification ET la suppression sont réservées aux administrateurs du tableau  et ne sont visibles que si ils sont bien administrateur grâcee à un if dans le template.

- *Difficultés :* La principale difficulté était de bien gérer les relations entre les catégories et les tableaux, en effet, lors de la création du modèle il a fallu que je pense a cette relation en 1 tableau pour n catégories. Il fallait notamment s'assurer qu'une catégorie soit toujours associée au bon tableau et qu'un utilisateur ne puisse pas intervenir sur les catégories d'un autre tableau pour des raisons de cyber sécurité.

- *Limites :* Les catégories ne peuvent être gérées que de manière assez classique : création, modification et suppression. Une amélioration future pourrait etre le changement d'ordre des catégories dans le même style que le drag and drop des cartes en renseignant peut etre une ligne ID d'ordre dans la table des catégories.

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

=== Création et gestion des cartes

- *Développé par :* Maxence

- *Comment :* Pour ajouter une carte, le bouton "créer une cartee permet d'ouvrir le formulaire utilisé pour cela. les fonctions de la view utilisées sont createNewCard CardDeletion et editCard : Les cartes sont associées à une catégorie et possèdent un créateur. Lors de leur création, la fonction récupère les informations du formulaire et les enregistre dans la base de données.
  J'ai également ajouté la possibilité d'associer plusieurs collaborateurs à une carte grâce à une relation many to many entre les utilisateurs et les cartes : je récupère la liste des identifiants envoyés par le formulaire avec request.POST.getlist(), puis je vérifie que les utilisateurs sélectionnés appartiennent bien au tableau avant de les associer.
  Enfin, les options pour supprimer ainsi que modifier une carte sont relativement similaires aux tableaux ainsi qu'aux catégories.

- *Difficultés :* La gestion des collaborateurs a été une difficulté supplémentaire. il s'agissait également d'un many to many mais étant un peu différent du premier, il a fallu s'adapter et trouver comment cela fonctionnait. J'ai notamment utilisé getlist() pour récupérer plusieurs valeurs provenant d'un même formulaire, puis set() pour enregistrer les associations dans la base de données.

- *Limites :* Les cartes restent relativement simples et ne proposent pas encore certaines fonctionnalités que l'on pourrait retrouver sur des outils plus avancés, comme les dates limites, les pièces jointes ou les commentaires, ces fonctions étaient bien plus longues à implémenter.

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

=== Gestion des membres et des permissions

- *Développé par :* Maxence

- *Comment :* J'ai créé une fonction permettant à plusieurs utilisateurs de travailler sur un même tableau.
  Pour supprimer un utilisateur, il faut vous rendre dans l'icon avec deux silouhettes, puis l'icone de poubelle, pour les promouvoir, l'icone de silouhette jaune. Enfin, pour ajouter un membre au tableau, l'icone de silouhette avec un "+" permet de rentrer le mail d'un utilisateur.
  La table Membership fait le lien entre un utilisateur et un tableau et permet de lui attribuer un rôle : administrateur ou utilisateur.
  La vue permettant d'ajouter des utilisateur addmembers possède dans un premier temps une verification permettant d'assurer que l'administrateur est la personne qui essaie d'ajouter, ensuite, une verification permettant de vérifier l'existance de l'utilisateur est faite, enfin, ce dernier est ajouté si il existe des messages d'erreurs ou de reussite sont envoyés en fonction de l'issue de la fonction.
  Pour que les administrateurs puissent garder le controle du tableau, j'ai égalment développé les fonctions permettant d'ajouter un membre à un tableau, de le retirer, de quitter un tableau ou encore de promouvoir un utilisateur au rang d'administrateur si on st administrateur soi même.
  La fonction is_admin_tab permet de vérifier facilement si un utilisateur possède les droits d'administration sur un tableau.

- *Difficultés :* Jai du faire très attentions au notions de sécurité pour éviter toute action qui pourrait promouvoir a mauvaise personne ou que le sutilsiateurs puisse s'auto promouvoir, cela a été évité grace à dee multiples verifications dans les différentes vues.

- *Limites :* Nous n'avons développé que deux niveaux de droits, nous aurions pu en créer plus avec plus de temps.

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

- *Comment :* Outre la suppression de pagee, il fallait pouvoir se déconnecter, j'ai ajouté alors un bouton pour se déconnecter, celui ci supprime la session en cours et renvoie vers la page d'accueil avec les liens de connexion.

#figure(
  image("../rapport-projet/img/decon.png", width: 80%),
  caption: [Bouton de deconnexion],
)

=== quitter un tableau

- *Développé par :* Maxence

- *Comment :* En plus de la suppression de tableaux, il était nécéssaire de pouvoir également le quitter aussi, pour c faire, j'ai réalisé une fonction similaire à la fonction de suppression de membres, mais pour soi même. en cliquant sur le bouton rouge à coté des utilsateurs vous  pourrez alors quitter le tableau auquel vous êtes assignés.

- *Limites :* ajouter unee intrface de confirmation aurait pu ^un point supplémentair  à ajouter afin d'éviter une mauvaise manipulation.

#figure(
  image("../rapport-projet/img/decon.png", width: 80%),
  caption: [Bouton de deconnexion],
)