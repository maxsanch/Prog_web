from django.urls import path
from . import views

app_name='projet'
urlpatterns = [
    path('', views.welcome, name='welcome-view'),
    path('connexion/', views.connexion, name="connexion-view"),
    path('inscription/', views.inscription, name="inscription-view"),
    path("handleConnexion/", views.handleConnexion, name="handleConnexion"),
    path("handleInscription/", views.handleInscription, name="handleInscription"),
    path("createNewTable/", views.createNewTable, name="createNewTable"),
    path("createNewCategory/<int:tableauId>", views.createNewCategory, name="createNewCategory"),
]