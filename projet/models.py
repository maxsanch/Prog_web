from django.db import models
from django.contrib.auth.models import AbstractUser

# Create your models here.

class User(models.Model):
    class User(AbstractUser):
    username = None

    email = models.EmailField(unique=True)

    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = []

class Card(models.Model):
    title = models.CharField(max_length = 200)
    content = model.textField()

    id_user = models.ForeignKey(User, on_delete=models.CASCADE, related_name="user")
    id_categorie = models.ForeignKey(Categorie, on_delete=models.CASCADE, related_name="categorie")

class Categorie(models.Model):
    name = models.CharField(max_length = 200)
    description = model.textField()

    id_tableau = models.ForeignKey(Tableau, on_delete=models.CASCADE, related_name="tableau")

class Tableau(models.Model):
    name = models.CharField(max_length = 200)
    users = models.ManyToManyField(User, through = 'membership', related_name='tableaux')

class membership(models.Model):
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