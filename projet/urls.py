from django.urls import path
from . import views


app_name='projet'
urlpatterns = [
    path('', views.welcome, name='welcome-view'),
    path('tableau/<int:tableauId>', views.welcome, name='tableau-view'),
    path('connexion/', views.connexion, name="connexion-view"),
    path('inscription/', views.inscription, name="inscription-view"),
    path("handleConnexion/", views.handleConnexion, name="handleConnexion"),
    path("handleInscription/", views.handleInscription, name="handleInscription"),
    path("createNewTable/", views.createNewTable, name="createNewTable"),
    path("createNewCategory/<int:tableauId>", views.createNewCategory, name="createNewCategory"),
    path("createNewCard/<int:tableauId>/<int:CategorieId>", views.createNewCard, name="createNewCard"),
    path("addmembers/<int:tableauId>", views.addmembers, name="addmembers"),
    path("TableDeletion/<int:tableauId>", views.TableDeletion, name="TableDeletion"),
    path("CategoryDeletion/<int:tableauId>/<int:CategorieId>", views.CategoryDeletion, name="CategoryDeletion"),
    path("CardDeletion/<int:tableauId>/<int:cardId>", views.CardDeletion, name="CardDeletion"),
    path("editCard/<int:tableauId>/<int:cardId>", views.editCard, name="editCard"),
    path("editCategorie/<int:tableauId>/<int:CategorieId>", views.editCategorie, name="editCategorie"),
    path("editTab/<int:tableauId>", views.editTab, name="editTab"),
    path("changeCategory/<int:tableauId>/<int:CategorieId>/<int:cardId>", views.changeCategory, name="changeCategory"),
    path("removeUser/<int:tableauId>/<int:userId>", views.removeUser, name="removeUser"),
    path("leftTable/<int:tableauId>", views.leftTable, name="leftTable"),
    path("upgradeUser/<int:tableauId>/<int:userId>", views.upgradeUser, name="upgradeUser"),
    path("deconnexion/", views.deconnexion, name="deconnexion"),
    path("profile/", views.editProfile, name="profile"),
    path("profile/password/", views.profilePassword, name="profilePassword"),
    path("profile/preferences/", views.profilePreferences, name="profilePreferences"),
    path("profile/tables/", views.profileTables, name="profileTables"),
    path("handleProfile/", views.handleProfile, name="handleProfile"),
    path("removeUserFromCard/<int:tableauId>/<int:cardId>/<int:userId>", views.removeUserFromCard, name="removeUserFromCard"),
    path("handlePassword/", views.handlePassword, name="handlePassword"),
    path("handlePhoto/", views.handlePhoto, name="handlePhoto"),
    path("handleDeleteAccount/", views.handleDeleteAccount, name="handleDeleteAccount"),
]