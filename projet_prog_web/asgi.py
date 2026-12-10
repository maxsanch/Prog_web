"""
ASGI config for projet_prog_web project.

It exposes the ASGI callable as a module-level variable named ``application``.

For more information on this file, see
https://docs.djangoproject.com/en/6.1/howto/deployment/asgi/
"""

# Page nécéssaire au déplacement en direct des cartes pour gérer les websockets
# la majoritée du code provient de channels.readthedocs.io

import os
from django.core.asgi import get_asgi_application

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "projet_prog_web.settings")
django_asgi_app = get_asgi_application()

from channels.routing import ProtocolTypeRouter, URLRouter

# j'ai du utiliser ça plutot que authMiddlewareStack car on a nos propres  users... donc le truc de base de django marche pas 
from channels.sessions import SessionMiddlewareStack
from channels.security.websocket import AllowedHostsOriginValidator
import projet.routing

application = ProtocolTypeRouter({
    "http": django_asgi_app,
    "websocket": AllowedHostsOriginValidator(
        SessionMiddlewareStack(
            URLRouter(projet.routing.websocket_urlpatterns)
        )
    ),
})