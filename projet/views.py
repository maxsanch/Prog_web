# imports

from django.contrib.auth.hashers import make_password, check_password
from django.shortcuts import render, get_object_or_404, redirect
from django.http import HttpResponse, HttpResponseRedirect, Http404
from django.template import Template, Context
from django.contrib.auth import logout
from django.urls import reverse

from .models import Categorie, Tableau, Utilisateur, Card, Membership

# Create your views here.

# Fonctions pour aller plus vite globalement

def get_current_user(request):
    user_id = request.session.get('user_id')
    if not user_id:
        return None
    return get_object_or_404(Utilisateur, id=user_id)

def is_admin_tab(user, tableau):
    return Membership.objects.filter(
        user=user,
        tableau=tableau,
        role=Membership.Role.ADMIN
    ).exists()

# Vues d'accueil

def welcome(request, tableauId=None):
    # Si l'utilisateur n'est pas connecté, on le renvoie vers la page de connexion
    user = get_current_user(request)
    if user is None:
        return HttpResponseRedirect(reverse('projet:connexion-view'))

    tableaux = user.tableaux.all()
    tableau=None
    categories=[]
    is_admin=None
    userList=[]

    if tableauId is not None:
        tableau = get_object_or_404(Tableau, id=tableauId, users__id=user.id)
        categories = tableau.categories.all()
        is_admin=is_admin_tab(user, tableau)
    
        if is_admin is True:
            userList = tableau.users.all()

    context = {
        'user': user,
        'tableaux': tableaux,
        "tableau": tableau,
        "categories": categories,
        "is_admin": is_admin,
        "utilisateurs": userList
    }

    return render(request, 'projet/index.html', context)
    
# Connexion et inscription

def connexion(request):
    return render(request, 'projet/connexion.html')
def inscription(request):
    return render(request, 'projet/inscription.html')

def handleConnexion(request):
    email = request.POST.get("mail")
    password = request.POST.get("password")

    user = Utilisateur.objects.get(email=email)

    if user and check_password(password, user.password):
        request.session.cycle_key()
        request.session['user_id'] = user.id
        return redirect("projet:welcome-view")
        
    return render(request, 'projet/connexion.html', {
        'error': 'Identifiants incorrects.'
    })

def handleInscription(request):
    firstName = request.POST.get('prenom')
    lastName = request.POST.get('nom')
    email = request.POST.get('mail')
    password = request.POST.get('password')

    if Utilisateur.objects.filter(email=email).exists():
        return render(request, 'projet/inscription.html', {
            'error': 'Cette adresse email est déjà utilisée.'
        })

    user = Utilisateur.objects.create(
        first_name=firstName,
        last_name=lastName,
        email=email,
        password=make_password(password)
    )
    user.save()

    request.session['user_id'] = user.id
    request.session.cycle_key()

    return redirect('projet:welcome-view')

def deconnexion(request):
    request.session.flush()
    return redirect('projet:welcome-view')

# Ajouts de cartes

def createNewTable(request):
    user = get_current_user(request)
    if user is None:
        return redirect('projet:connexion-view')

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

    return redirect('projet:tableau-view', tableau.id)

def createNewCategory(request, tableauId):
    user = get_current_user(request)
    if user is None:
        return redirect('projet:connexion-view')
    tableau = get_object_or_404(Tableau, id=tableauId, users__id=user.id)

    Categorie.objects.create(
        name=request.POST.get('name'),
        description=request.POST.get('content'),
        creator=user,
        tableau=tableau
    )

    return redirect('projet:tableau-view', tableauId)

def createNewCard(request, CategorieId, tableauId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:connexion-view')
    
    tableau = get_object_or_404(Tableau, id=tableauId, users=user)

    categorie = get_object_or_404(Categorie, id=CategorieId, tableau=tableau)

    Card.objects.create(
        title=request.POST.get('name'),
        content=request.POST.get('content'),
        creator=user,
        categorie=categorie
    )

    return redirect('projet:tableau-view', tableauId)

def addmembers(request, tableauId):
    current_user = get_current_user(request)
    if current_user is None:
        return redirect('projet:connexion-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=current_user)
    if not is_admin_tab(current_user, tableau):
        return redirect('projet:tableau-view', tableauId)
    

    new_user = get_object_or_404(
        Utilisateur,
        email=request.POST.get('mail')
    )

    Membership.objects.get_or_create(
        user=new_user,
        tableau=tableau,
        defaults={
            'role': Membership.Role.USER
        }
    )

    return redirect('projet:tableau-view', tableauId)

def TableDeletion(request, tableauId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:connexion-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)

    if not is_admin_tab(user, tableau):
        return redirect('projet:tableau-view', tableauId)

    tableau.delete()
    return redirect('projet:welcome-view')

def CategoryDeletion(request, tableauId, CategorieId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:connexion-view')

    tableau = get_object_or_404(Tableau, id=tableauId, users=user)
    categorie = get_object_or_404(Categorie, id=CategorieId, creator_id=user)

    if not is_admin_tab(user, tableau):
        return redirect('projet:tableau-view', tableauId)

    categorie.delete()
    return redirect('projet:tableau-view', tableauId)

def CardDeletion(request, tableauId, cardId):
    user = get_current_user(request)

    if user is None:
        return redirect('projet:connexion-view')

    carte = get_object_or_404(Card, id=cardId, creator=user)
    
    carte.delete()
    return redirect('projet:tableau-view', tableauId)