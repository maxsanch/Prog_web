from django.db import models
from django.conf import settings

# Create your models here.

class Utilisateur(models.Model):
    first_name = models.CharField(max_length=100)
    last_name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    password = models.CharField(max_length=255)

    def __str__(self):
        return self.email

class Tableau(models.Model):
    name = models.CharField(max_length = 200)
    content = models.TextField(null=True, blank=True)
    users = models.ManyToManyField(Utilisateur, through = 'membership', related_name='tableaux')

class Categorie(models.Model):
    name = models.CharField(max_length = 200)
    description = models.TextField()
    id_user = models.ForeignKey(Utilisateur, on_delete=models.CASCADE, related_name="creator", default="1")
    id_tableau = models.ForeignKey(Tableau, on_delete=models.CASCADE, related_name="tableau")

class Card(models.Model):
    title = models.CharField(max_length = 200)
    content = models.TextField()

    id_user = models.ForeignKey(Utilisateur, on_delete=models.CASCADE, related_name="user")
    id_categorie = models.ForeignKey(Categorie, on_delete=models.CASCADE, related_name="categorie")

# pour affilier un user et son tableau 
class membership(models.Model):
    class Role(models.TextChoices):
        ADMIN = 'ADMIN', 'Administrateur'
        USER = 'USER', 'Utilisateur'

    user = models.ForeignKey(
        Utilisateur,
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