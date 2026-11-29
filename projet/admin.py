from django.contrib import admin
from .models import Utilisateur, Tableau, Categorie, Card, membership

# Register your models here.

admin.site.register(Utilisateur)
admin.site.register(Tableau)
admin.site.register(Categorie)
admin.site.register(Card)
admin.site.register(membership)