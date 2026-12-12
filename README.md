# Gestio

Application web de gestion de projets collaborative, inspirée de Trello.
Projet de Programmation Web — ENSISA, 1re année Informatique et Réseaux (2026-2027).

**Équipe :** Maxence, Johan, Celestin.

## Fonctionnalités

- Inscription, connexion et déconnexion
- Tableaux, catégories et cartes (création, modification, suppression)
- Déplacement des cartes en glisser-déposer
- Gestion des membres d'un tableau (ajout, retrait, rôle administrateur)
- Profil : modification des informations, du mot de passe et de la photo
- Thème clair / sombre

## Technologies

Python, Django, Django Channels, HTML, CSS, JavaScript

## Installation

```bash
git clone https://github.com/maxsanch/Prog_web.git
cd Prog_web
pip install django pillow daphne channels
python manage.py migrate
python manage.py runserver
```

L'application est ensuite accessible sur http://127.0.0.1:8000
