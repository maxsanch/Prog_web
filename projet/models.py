from django.db import models
from django.conf import settings

# Create your models here.

class Utilisateur(models.Model):
    first_name = models.CharField(max_length=100)
    last_name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    password = models.CharField(max_length=255)
    photo = models.ImageField(upload_to='avatars/', blank=True, null=True)

    def __str__(self):
        return self.email

class Tableau(models.Model):
    name = models.CharField(max_length = 200)
    content = models.TextField(null=True, blank=True)
    users = models.ManyToManyField(Utilisateur, through = 'membership', related_name='tableaux')
    def __str__(self):
        return self.name

# pour affilier un user et son tableau 
class Membership(models.Model):
    class Role(models.TextChoices):
        ADMIN = 'ADMIN', 'Administrateur'
        USER = 'USER', 'Utilisateur'

    user = models.ForeignKey(
        Utilisateur,
        on_delete=models.CASCADE,
        related_name="memberships"
    )

    tableau = models.ForeignKey(
        Tableau,
        on_delete=models.CASCADE,
        related_name="memberships"
    )

    role = models.CharField(
        max_length=5,
        choices=Role.choices,
        default=Role.USER
    )

class Categorie(models.Model):
    name = models.CharField(max_length = 200)
    description = models.TextField()
    # qui à créé la catégorie ? 
    creator = models.ForeignKey(Utilisateur, on_delete=models.CASCADE, related_name="categories_creees")
    # dans quel tableau est cette catégorie
    tableau = models.ForeignKey(Tableau, on_delete=models.CASCADE, related_name="categories")

class Card(models.Model):
    title = models.CharField(max_length = 200)
    content = models.TextField()

    creator = models.ForeignKey(Utilisateur, on_delete=models.CASCADE, related_name="carte_creees")
    categorie = models.ForeignKey(Categorie, on_delete=models.CASCADE, related_name="cartes")

    collaborateurs = models.ManyToManyField(
        Utilisateur,
        related_name="carte_colabore",
        blank=True
    )