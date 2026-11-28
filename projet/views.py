from django.shortcuts import render, get_object_or_404
from django.http import Http404
from django.urls import reverse
from django.http import HttpResponse, HttpResponseRedirect
from django.template import Template, Context
from .models import Categorie, Tableau, User, Card, membership

# Create your views here.

def welcome(request):
    return render(request, 'projet/index.html')

def connexion(request):
    return render(request, 'projet/connexion.html')

def inscription(request):
    return render(request, 'projet/inscription.html')

def handleConnexion(request):
    return HttpResponseRedirect(reverse('projet:welcome-view'))