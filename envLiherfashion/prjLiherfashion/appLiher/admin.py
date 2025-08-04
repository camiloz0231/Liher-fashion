from django.contrib import admin
from .models import (
    Carrito, Catalogo, Categoria, Color, Envios,
    Identificacion, Inventario, Pedidos, Reembolsos,
    Talla, Usuarios
)

# Register your models here.
admin.site.register(Carrito)
admin.site.register(Catalogo)
admin.site.register(Categoria)
admin.site.register(Color)
admin.site.register(Envios)
admin.site.register(Identificacion)
admin.site.register(Inventario)
admin.site.register(Pedidos)
admin.site.register(Reembolsos)
admin.site.register(Talla)
admin.site.register(Usuarios)