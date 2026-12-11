# imports

from django.shortcuts import render, get_object_or_404, redirect
from django.http import HttpResponse, HttpResponseRedirect, Http404

from django.template import Template, Context
from django.urls import reverse
from django.contrib import messages

from django.contrib.auth.password_validation import validate_password
from django.contrib.auth.hashers import make_password, check_password
from django.contrib.auth import logout

from django.views.decorators.http import require_POST
from django.core.exceptions import ValidationError

from .models import Categorie, Tableau, Utilisateur, Card, Membership

# pour wbsockets 
from channels.layers import get_channel_layer
from asgiref.sync import async_to_sync

# pour les photos de profil
from PIL import Image

# Create your views here.

# Fonctions pour aller plus vite globalement

def get_current_user(request):
    # récupère l'utilisateur si connecté et le renvoie si il l'est
    user_id = request.session.get('user_id')
    if not user_id:
        return None
    return get_object_or_404(Utilisateur, id=user_id)

def get_profile_context(user):
    return {
        'user': user,
        'nb_cartes': Card.objects.filter(creator=user).count(),
    }

def is_admin_tab(user, tableau):
    return Membership.objects.filter(
        user=user,
        tableau=tableau,
        role=Membership.Role.ADMIN
    ).exists()

##############################
# VUE POUR LA PAGE TABLEAUX #
##############################

def welcome(request, tableauId=None):
    # Si l'utilisateur n'est pas connecté, on le renvoie vers la page de connexion
    user = get_current_user(request)
    if user is None:
        return render(request, 'projet/index.html')

    # on récupère tout les tableaux de l'utilisateur et potentiellement les catégories si un tableau est ouvert
    tableaux = user.tableaux.all()
    tableau=None
    categories=[]
    is_admin=None
    userList=[]

    if tableauId is not None:
        tableau = get_object_or_404(Tableau, id=tableauId, users__id=user.id)
        categories = tableau.categories.all()
        is_admin=is_admin_tab(user, tableau)
        userList = tableau.users.all()
        members = Membership.objects.filter(tableau=tableau).select_related('user')

        userList = [
            {
                'user': membership.user,
                'role': membership.role
            }
            for membership in members
        ]
    
    # on donne tout au template

    context = {
        'user': user,
        'tableaux': tableaux,
        "tableau": tableau,
        "categories": categories,
        "is_admin": is_admin,
        "utilisateurs": userList
    }

    return render(request, 'projet/tableaux.html', context)

############################ 
# CONNEXION ET INSCRIPTION #
############################

def connexion(request):
    # anti douilleurs (même si il ne devrait rien faire de dangereux en mettant /connexion dans l'URL)
    user = get_current_user(request)
    if user is not None:
        return redirect("projet:welcome-view")

    return render(request, 'projet/connexion.html')

def inscription(request):
    user = get_current_user(request)
    if user is not None:
        return redirect("projet:welcome-view")

    return render(request, 'projet/inscription.html')

def handleConnexion(request):
    # on récupère les datas des formulaires
    email = request.POST.get("mail")
    password = request.POST.get("password")

    # on test si l'utilisateur existe
    try:
        user = Utilisateur.objects.get(email=email)
    except Utilisateur.DoesNotExist:
        return render(request, "projet/connexion.html", {
            "error": "Cet utilisateur n'existe pas."
        })

    # on test le password
    if user and check_password(password, user.password):
        request.session.cycle_key()
        request.session['user_id'] = user.id
        return redirect("projet:welcome-view")
        
    return render(request, 'projet/connexion.html', {
        'error': 'Identifiants incorrects.'
    })

def handleInscription(request):
    # on récupère les datas des formulaires
    firstName = request.POST.get('prenom')
    lastName = request.POST.get('nom')
    email = request.POST.get('mail')
    password = request.POST.get('password')

    if Utilisateur.objects.filter(email=email).exists():
        return render(request, 'projet/inscription.html', {
            'error': 'Cette adresse email est déjà utilisée.'
        })

    # Utilise valid password de django pour éviter les mots de passes simple et court
    try:
        validate_password(password)
    except ValidationError as e:
        return render(request, 'projet/inscription.html', {
            'error': " ".join(e.messages)
        })

    # si l'utilisateur a pas la même email qu'un autre on le crée
    user = Utilisateur.objects.create(
        first_name=firstName,
        last_name=lastName,
        email=email,
        password=make_password(password)
    )
    user.save()

    # pour ouvrir une session et le maintenir connecté
    request.session['user_id'] = user.id
    request.session.cycle_key()

    return redirect('projet:welcome-view')

def deconnexion(request):
    request.session.flush()
    return redirect('projet:welcome-view')

##########
# AJOUTS #
##########

# nouveau tableau
def createNewTable(request):
    user = get_current_user(request)
    if user is None:
        return redirect('projet:welcome-view')

    # à partir des datas on crée un tableau et on ajoute une ligne à member ship définissant notre admin du tableau
    formname = request.POST.get('name')
    formcontent = request.POST.get('content')

    tableau = Tableau.objects.create(
        name=formname,
        content=formcontent
    )

    Membership.objects.create(
        user=user,
        tableau=tableau,
        role='ADMIN'
    )

    messages.success(request, "Tableau créé.")

    return redirect('projet:tableau-view', tableau.id)

# nouvelle catégorie
def createNewCategory(request, tableauId):
    user = get_current_user(request)
    if user is None:
        return redirect('projet:welcome-view')
    
    # on l'ajout à un tableau, lee user id permet d'être certain qu'un user n'essaie pas de pirater un tableau auter que le sien
    tableau = get_object_or_404(Tableau, id=tableauId, users__id=user.id)

    Categorie.objects.create(
        name=request.POST.get('name'),
        description=request.POST.get('content'),
        creator=user,
        tableau=tableau
    )

    messages.success(request, "Catégorie créée.")
    return redirect('projet:tableau-view', tableauId)

# nouvelle carte
def createNewCard(request, CategorieId, tableauId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')
    
    # même principe que pour les tableaux
    tableau = get_object_or_404(Tableau, id=tableauId, users=user)
    categorie = get_object_or_404(Categorie, id=CategorieId, tableau=tableau)

    card = Card.objects.create(
        title=request.POST.get('name'),
        content=request.POST.get('content'),
        creator=user,
        categorie=categorie
    )

    collaborateurs_liste = request.POST.getlist("collaborateurs")

    # vérif coté back pour savoir si l'utilisateur est bien dans ce tableau (éviter les tentativees de bidouillages)
    collaborateurs = tableau.users.filter(id__in=collaborateurs_liste)
    card.collaborateurs.set(collaborateurs)
    messages.success(request, "Carte ajoutée.")

    return redirect('projet:tableau-view', tableauId)

# ajouter un utilisateur à un tableau
def addmembers(request, tableauId):
    current_user = get_current_user(request)
    if current_user is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=current_user)

    # vérifier si admin coté back
    if not is_admin_tab(current_user, tableau):
        return redirect('projet:tableau-view', tableauId)
    
    # existance de l'utilisateur 
    try:
        new_user = Utilisateur.objects.get(email=request.POST.get('mail'))
    except Utilisateur.DoesNotExist:
        messages.error(request, "L'utilisateur n'existe pas.")
        return redirect('projet:tableau-view', tableauId)

    # permet dee récupérer soit les informations soit le fait d'avoir été created 
    membership, created = Membership.objects.get_or_create(
        user=new_user,
        tableau=tableau,
        defaults={
            'role': Membership.Role.USER
        }
    )

    if created:
        messages.success(request, "Utilisateur ajouté.")
    else:
        messages.warning(request, "Cet utilisateur est déjà membre.")

    return redirect('projet:tableau-view', tableauId)

# supprimer un tableau 
def TableDeletion(request, tableauId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)

    if not is_admin_tab(user, tableau):
        return redirect('projet:tableau-view', tableauId)

    tableau.delete()
    messages.success(request, "tableau supprimé.")
    return redirect('projet:welcome-view')

# supprimer une catégorie
def CategoryDeletion(request, tableauId, CategorieId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)
    categorie = get_object_or_404(Categorie, id=CategorieId, creator_id=user)

    if not is_admin_tab(user, tableau):
        return redirect('projet:tableau-view', tableauId)

    categorie.delete()
    messages.success(request, "Catégorie supprimée.")
    return redirect('projet:tableau-view', tableauId)

# supprimer une carte
def CardDeletion(request, tableauId, cardId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    carte = get_object_or_404(Card, id=cardId, creator=user)
    
    carte.delete()
    messages.success(request, "carte supprimée.")
    return redirect('projet:tableau-view', tableauId)

# modification de cartes
def editCard(request, tableauId, cardId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    card = get_object_or_404(Card, id=cardId, creator_id=user)

    if card:
        tableau = get_object_or_404(Tableau, id=tableauId, users=user)
        card.content = request.POST.get('content')
        card.title = request.POST.get("title")

    return redirect('projet:tableau-view', tableauId)

# modifier une catégorie 
def editCategorie(request, tableauId, CategorieId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    categorie = get_object_or_404(Categorie, id=CategorieId)

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)

    if is_admin_tab(user, tableau):
        categorie.description = request.POST.get('content')
        categorie.name = request.POST.get("title")
        categorie.save()

    messages.success(request, "Catégorie modifiée.")
    return redirect('projet:tableau-view', tableauId)

# modifier un tableau
def editTab(request, tableauId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)

    if is_admin_tab(user, tableau):
        tableau.content = request.POST.get('content')
        tableau.name = request.POST.get("title")
        tableau.save()

    messages.success(request, "Tableau modifié.")
    return redirect('projet:tableau-view', tableauId)

# gérer coté back le changement de catégorie erpris du fetch du js
def changeCategory(request, tableauId, CategorieId, cardId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)
    card = get_object_or_404(Card, id=cardId)
    categorie = get_object_or_404(Categorie, id=CategorieId, tableau=tableau)

    if categorie.tableau_id != tableau.id:
        return HttpResponse(status=403)

    if card.categorie.tableau_id != tableau.id:
        return HttpResponse(status=403)
    
    card.categorie = categorie
    card.save()

    # gérer le direct : envoyer les données a traiter sur les autres clients
    channel_layer = get_channel_layer()

    async_to_sync(channel_layer.group_send)(
        f"tableau_{tableauId}",
        {
            "type": "card_moved",
            "card_id": card.id,
            "category_id": categorie.id
        }
    )

    return HttpResponse(status=200)

# modifier son profil
def editProfile(request):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    return render(request, 'projet/profile.html', get_profile_context(user))

# modifier le mdp
def profilePassword(request):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    return render(request, 'projet/profilePassword.html', get_profile_context(user))

# vue pour modifier les préférences theme
def profilePreferences(request):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    return render(request, 'projet/profilePreferences.html', get_profile_context(user))

# supprimer un utilisateur du tableau
def removeUser(request, tableauId, userId):
    # me car l'user est différent
    me = get_current_user(request)

    if me is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=me)
    userToRemove = get_object_or_404(Utilisateur, id=userId)

    if tableau is None:
        return HttpResponse(status=403)

    # évite de s'auto ban (il faut passer par quitter)
    if me.email == userToRemove.email:
        messages.error(request, "Vous ne pouvez pas vous bannir vous même.")
        return redirect('projet:tableau-view', tableauId)
    
    # on récupère le membre et on enlève sa ligne de membership
    membreToRemove = get_object_or_404(Membership, tableau=tableau, user=userToRemove)
    membreToRemove.delete()

    return redirect('projet:tableau-view', tableauId)

# quitter un tableau (marche presque pareil que removeUser, je préférais faire deux fonctions distinctes)
def leftTable(request, tableauId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)
    userToRemove = get_object_or_404(Utilisateur, id=user.id)

    if tableau is None:
        return HttpResponse(status=403)

    membreToRemove = get_object_or_404(Membership, tableau=tableau, user=userToRemove)

    membreToRemove.delete()

    messages.success(request, "Vous avez quitté le tableau.")
    
    return redirect('projet:welcome-view')

# pour upgrade un utilisateur au rang d'admin si on l'est soi même
def upgradeUser(request, tableauId, userId):
    me = get_current_user(request)

    if me is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=me)
    userToRemove = get_object_or_404(Utilisateur, id=userId)

    if tableau is None:
        return HttpResponse(status=403)

    if me.email == userToRemove.email:
        messages.error(request, "Vous ne pouvez pas vous auto promouvoir...")
        return redirect('projet:tableau-view', tableauId)
        
    membreToUp = get_object_or_404(Membership, tableau=tableau, user=userToRemove)

    membreToUp.role = "ADMIN"
    membreToUp.save()

    messages.success(request, "L'utilsateur a bien été promu")

    return redirect('projet:tableau-view', tableauId)

# refuser les requetes GET car si on ouvre directement /handleProfile/ on enregistre des valeurs vide
@require_POST
def handleProfile(request):
    # Permet de récuperer les nouvelles informations de l'utilisateur modifiés depuis le profil
    user = get_current_user(request)
    if user is None:
        return redirect('projet:welcome-view')

    firstName = request.POST.get('prenom')
    lastName = request.POST.get('nom')
    email = request.POST.get('email')

    #  vérifie si l'email est pas déjà utilisé
    if Utilisateur.objects.filter(email=email).exclude(id=user.id).exists():
        context = get_profile_context(user)
        context['error'] = 'Cette adresse email est déjà utilisée.'
        return render(request, 'projet/profile.html', context)

    user.first_name = firstName
    user.last_name = lastName
    user.email = email

    user.save()

    return redirect('projet:profile')

@require_POST
def handlePassword(request):
    #permet de recup les nouvelles informations sur le mot de passe

    user = get_current_user(request)
    if user is None:
        return redirect('projet:welcome-view')

    old_password = request.POST.get('old_password', '')
    password = request.POST.get('password', '')
    confirm = request.POST.get('confirm_password', '')

    context = get_profile_context(user)

    #verifie si l'utilisateur connait son mot de passe avant de le remodifier

    if not check_password(old_password, user.password):
        context['error'] = 'Mot de passe actuel incorrect.'
        return render(request, 'projet/profilePassword.html', context)

    #verifier si le nouveau mot de passe est bien retapé une deuxieme fois sinon on accepte pas
    if password != confirm:
        context['error'] = 'Les deux mots de passe ne correspondent pas.'
        return render(request, 'projet/profilePassword.html', context)

    #verifie que l'ancien mdp n'est pas utilisé pour le nouveau
    if check_password(password, user.password):
        context['error'] = 'Le nouveau mot de passe doit être différent de l\'actuel.'
        return render(request, 'projet/profilePassword.html', context)

    #  vérifie la compléxité du mdp
    try:
        validate_password(password)
    except ValidationError as e:
        context['error'] = " ".join(e.messages)
        return render(request, 'projet/profilePassword.html', context)

    user.password = make_password(password)

    user.save()

    if user.password:
        messages.success(request, "Le mot de passe a été changé !")
    else:
        messages.warning(request, "Erreur, veuillez réessayer..")

    return redirect('projet:profilePassword')

# supprimer un collaborateur d'une carte
def removeUserFromCard(request, tableauId, cardId, userId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:welcome-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)
    card = get_object_or_404(
        Card,
        id=cardId,
        categorie__tableau=tableau
    )

    collaborateur = get_object_or_404(
        tableau.users,
        id=userId
    )

    card.collaborateurs.remove(collaborateur)
    messages.success(request, "Collaborateur retiré.")


    return redirect('projet:tableau-view', tableauId)

#Pour l'ajout d'une photo de profil
@require_POST
def handlePhoto(request):

    user = get_current_user(request)
    if user is None:
        return redirect('projet:welcome-view')

    photo = request.FILES.get('photo')
    context = get_profile_context(user)

    if photo is None:
        context['error'] = 'Aucun fichier reçu.'
        return render(request, 'projet/profile.html', context)

    # verifier la taille en dessous de 2mo
    if photo.size > 2 * 1024 * 1024:
        context['error'] = 'La photo ne doit pas dépasser 2 Mo.'
        return render(request, 'projet/profile.html', context)

    # le fichier doit etre png ou jpeg
    try:
        image = Image.open(photo)
        image.verify()
        if image.format not in ('PNG', 'JPEG'):
            raise ValueError
    except Exception:
        context['error'] = 'Le fichier doit être une image PNG ou JPG.'
        return render(request, 'projet/profile.html', context)

    photo.seek(0)

    if user.photo:
        user.photo.delete(save=False)

    user.photo = photo
    user.save()

    return redirect('projet:profile')

# Pour la suppression du compte
@require_POST
def handleDeleteAccount(request):
    user = get_current_user(request)
    if user is None:
        return redirect('projet:welcome-view')

    if not check_password(request.POST.get('password', ''), user.password):
        messages.error(request, "Mot de passe incorrect, le compte n'a pas été supprimé.")
        return redirect('projet:profile')

    for tableau in user.tableaux.all():
        if tableau.users.count() == 1:
            tableau.delete()

    if user.photo:
        user.photo.delete(save=False)

    user.delete()
    request.session.flush()

    return redirect('projet:welcome-view')