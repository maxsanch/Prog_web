# Définit les routes WebSocket de l'application.

from django.urls import path
from . import consumers

websocket_urlpatterns = [
    path("ws/tableau/<int:tableau_id>/", consumers.TableauConsumer.as_asgi()),
]