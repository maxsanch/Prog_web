from django.contrib.auth.hashers import make_password, check_password
from django.shortcuts import render, get_object_or_404, redirect
from django.urls import reverse
from django.http import HttpResponse, HttpResponseRedirect, Http404
from django.template import Template, Context
from .models import Categorie, Tableau, User, Card, membership

# Create your views here.

def welcome(request):
    if request.session.get('user_id'):
        user = get_object_or_404(User, id=request.session.get('user_id'))
        context = {
            'user': user,
        }
        return render(request, 'projet/index.html', context)
    else:
        return HttpResponseRedirect(reverse('projet:connexion-view'))
    

def connexion(request):
    return render(request, 'projet/connexion.html')

def inscription(request):
    return render(request, 'projet/inscription.html')

def handleConnexion(request):
    email = request.POST.get("email")
    password = request.POST.get("password")

    try:
        user = User.objects.get(email=email)

        if check_password(password, user.password):
            request.session['user_id'] = user.id
            request.session.cycle_key()
            return redirect("projet:welcome-view")
    
    except User.DoesNotExist:
        pass
        
    return render(request, 'projet/connexion.html', {
        'error': 'Identifiants incorrects.'
    })

def handleInscription(request):
    firstName = request.POST.get('prenom')
    lastName = request.POST.get('nom')
    email = request.POST.get('mail')
    password = request.POST.get('password')

    if User.objects.filter(email=email).exists():
        return render(request, 'projet/inscription.html', {
            'error': 'Cette adresse email est déjà utilisée.'
        })

    user = User.objects.create(
            first_name=firstName,
            last_name=lastName,
            email=email,
            password=make_password(password)
    )
    user.save()

    request.session['user_id'] = user.id
    request.session.cycle_key()

    return redirect('projet:welcome-view')