from django.db import models
from django.contrib.auth.models import AbstractUser
from django.conf import settings

# Create your models here.

class User(AbstractUser):
    username = None
    email = models.EmailField(unique=True)
    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = []

class Tableau(models.Model):
    name = models.CharField(max_length = 200)
    users = models.ManyToManyField(User, through = 'membership', related_name='tableaux')

class Categorie(models.Model):
    name = models.CharField(max_length = 200)
    description = models.TextField()

    id_tableau = models.ForeignKey(Tableau, on_delete=models.CASCADE, related_name="tableau")

class Card(models.Model):
    title = models.CharField(max_length = 200)
    content = models.TextField()

    id_user = models.ForeignKey(User, on_delete=models.CASCADE, related_name="user")
    id_categorie = models.ForeignKey(Categorie, on_delete=models.CASCADE, related_name="categorie")


# pour affilier un user et son tableau 
class membership(models.Model):
    class Role(models.TextChoices):
        ADMIN = 'ADMIN', 'Administrateur'
        USER = 'USER', 'Utilisateur'
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE
    )

    tableau = models.ForeignKey(
        Tableau,
        on_delete=models.CASCADE
    )

    role = models.CharField(
        max_length=5,
        choices=Role.choices,
        default=Role.USER
    )