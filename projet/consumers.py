# code majoritairement tiré de la doc de django channel pour faire fonctionner les websockets

import json
from channels.generic.websocket import AsyncWebsocketConsumer
from channels.db import database_sync_to_async
from .models import Membership

class TableauConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        self.tableau_id = self.scope["url_route"]["kwargs"]["tableau_id"]
        user_id = await self.get_user_id()

        if not user_id or not await self.is_member(user_id):
            await self.close()
            return

        self.group_name = f"tableau_{self.tableau_id}"
        await self.channel_layer.group_add(self.group_name, self.channel_name)
        await self.accept()
    
    @database_sync_to_async
    def get_user_id(self):
        return self.scope["session"].get("user_id")
    
    async def disconnect(self, code):
        if hasattr(self, "group_name"):
            await self.channel_layer.group_discard(self.group_name, self.channel_name)

    async def card_moved(self, event):
        await self.send(text_data=json.dumps({
            "type": "card_moved",
            "card_id": event["card_id"],
            "category_id": event["category_id"],
        }))

    @database_sync_to_async
    def is_member(self, user_id):
        return Membership.objects.filter(
            user_id=user_id, tableau_id=self.tableau_id
        ).exists()