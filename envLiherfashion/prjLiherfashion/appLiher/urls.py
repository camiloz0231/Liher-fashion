from django.urls import path
from . import views  # Importa las funciones de vista desde el archivo views.py

urlpatterns = [

    #LO QUE EL USUARIO PUEDE VER 
    path('paginaprincipal/', views.paginaprincipal, name='paginaprincipal'),
    path('carrito/', views.carrito, name='carrito'),
    path('envio/', views.envio, name='envio'),
    path('Pago/', views.Pago, name='Pago'),
    path('identificacion/', views.identificacion, name='identificacion'),
    path('inicio/', views.inicio, name='inicio'),
    path('Vista_productos/', views.Vista_productos, name='Vista_productos'),
    path('registros/', views.registros, name='registros'),
    path('registro/', views.registro_usuario, name='registro_usuario'),
    path('registro/exito/', views.registro_exitoso, name='registro_exitoso'),


#CRUD DE USUARIOS REGISTRADOS
    path('registro/', views.registro_usuario, name='registro_usuario'),
    path('registro/exitoso/', views.registro_exitoso, name='registro_exitoso'),

    # URLs para el CRUD de Usuarios
    path('usuarios/', views.mostrar_usuarios, name='mostrar_usuarios'),
    path('usuarios/editar/<int:id>/', views.editar_usuario, name='editar_usuario'),
    path('usuarios/eliminar/<int:id>/', views.eliminar_usuario, name='eliminar_usuario'),


#CRUD DE EL ADMIN - INVENTARIO 
    path('inventario/', views.listar_productos_tabla, name='listar_productos_tabla'),
    # Crear un nuevo producto 
    path('inventario/crear/', views.crear_producto, name='crear_producto'),
    # Editar un producto 
    path('inventario/editar/<int:id>/', views.editar_producto, name='editar_producto'),
    # Eliminar un producto 
    path('inventario/eliminar/<int:id>/', views.eliminar_producto, name='eliminar_producto'),


path('catalogo/', views.catalogo, name='catalogo'),  # URL para la vista del catálogo

    # LOGIN Y LOGOUT
    path('login/', views.login_view, name='login'), # Usamos tu vista personalizada de login
    path('logout/', views.logout_view, name='logout'), # Usamos tu vista personalizada de logout
]



