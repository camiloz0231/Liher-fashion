
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.utils import timezone


# Importa los modelos necesarios, incluyendo Inventario y sus relacionados
from .models import Inventario, Categoria, Color, Talla, Usuarios


# Importa los formularios
from .forms import InventarioForm, UsuarioRegistroForm, UsuarioUpdateForm, LoginForm # ¡AÑADIDO: LoginForm!



# Importaciones para el login
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required # Para proteger vistas



def carrito(request):
    return render(request, 'vistas-usuario/Compra/Carrito.html')

def envio(request):
    return render(request, 'vistas-usuario/Compra/vistaDatosEnvio.html')


def Pago(request):
    return render(request, 'vistas-usuario/Compra/vistaPago.html')



def identificacion(request):
    return render(request, 'vistas-usuario/Compra/Identificacion.html')



def inicio(request):
    return render(request, 'vistas-usuario/login/Inicio.html')



def paginaprincipal(request):
    return render(request, 'vistas-usuario/PaginaPrincipal.html')



def registros(request):
    return render(request, 'vistas-usuario/login/Registros.html')



def vista_inventario(request):
    return render(request, 'admin/inventario/Vista-inventario.html')

def catalogo (request):
    return render(request, 'admin/catalogo/Catalogo.html')



def Vista_productos(request):
     return render(request, 'vistas-usuario/Productos.html')


# # Vista para mostrar los productos del inventario al usuario
# def Vista_productos(request):
#     # Obtener todos los productos del inventario
#     # Usamos .select_related() para optimizar las consultas a las tablas relacionadas
#     # (Categoría, Color, Talla) y evitar N+1 queries.
#     productos = Inventario.objects.select_related('idcategoria', 'idcolor', 'idtalla').all().order_by('producto')
    
#     context = {
#         'productos': productos,
#     }
#     return render(request, 'vistas-usuario/Productos.html', context)



#Importaciones de registro
 
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.utils import timezone
from .forms import UsuarioRegistroForm, UsuarioUpdateForm # Importa tus formularios
from .models import Usuarios # Importa tu modelo de usuario personalizado




# Vista de Registro de Usuario 
def registro_usuario(request):
    if request.method == 'POST':
        form = UsuarioRegistroForm(request.POST)
        if form.is_valid():
            usuario = form.save(commit=False) # No guarda aún para hashear la contraseña
            usuario.set_password(form.cleaned_data['password']) # Hashea la contraseña
            usuario.save()
            messages.success(request, 'Usuario registrado exitosamente. Ya puedes iniciar sesión.')
            return redirect('registro_exitoso') # Redirige a la página de éxito
        else:
            messages.error(request, 'Hubo un error en el registro. Por favor, verifica los datos.')
    else:
        form = UsuarioRegistroForm()
    return render(request, 'vistas-usuario/login/registro.html', {'form': form})



# Vista de éxito de registro
def registro_exitoso(request):
    return render(request, 'vistas-usuario/login/registro_exitoso.html')





# Vista de admin  para mostrar todos los Usuarios 
def mostrar_usuarios(request):
    usuarios = Usuarios.objects.all().order_by('usuario') # Obtiene todos los usuarios, ordenados
    contexto = {'usuarios': usuarios}
    return render(request, 'admin/usuarios-registrados/mostrar_usuarios.html', contexto) 





# Vista para editar un Usuario (UPDATE)
def editar_usuario(request, id):
    usuario = get_object_or_404(Usuarios, idusuarios=id) # Obtiene el usuario por su ID

    if request.method == 'POST':
        form = UsuarioUpdateForm(request.POST, instance=usuario)
        if form.is_valid():
            form.save() # Guarda los cambios
            messages.success(request, "Usuario actualizado exitosamente.")
            return redirect('mostrar_usuarios') # Redirige a la lista después de actualizar
        else:
            messages.error(request, "Error al actualizar el usuario. Por favor, verifica los datos.")
    else:
        form = UsuarioUpdateForm(instance=usuario) # Carga el formulario con los datos existentes
    return render(request, 'admin/usuarios-registrados/editar_usuario.html', {'form': form, 'usuario': usuario}) # <-- Aquí




# Vista para eliminar un Usuario (DELETE)
def eliminar_usuario(request, id):
    usuario = get_object_or_404(Usuarios, idusuarios=id) # Obtiene el usuario a eliminar

    if request.method == 'POST':
        usuario.delete() # Elimina el usuario
        messages.success(request, "Usuario eliminado exitosamente.")
        return redirect('mostrar_usuarios') # Redirige a la lista después de eliminar
    else:
        # vista  página de confirmación eliminar
        return render(request, 'admin/usuarios-registrados/eliminar_usuario.html', {'usuario': usuario})





#inventario crud 

# Vista para listar productos del inventario 


def listar_productos_tabla(request):
    # Obtener todos los productos del inventario
    # .select_related() para optimizar consultas a tablas relacionadas
    productos = Inventario.objects.select_related('idcategoria', 'idcolor', 'idtalla').all().order_by('producto')
    


    # Calcular estadísticas del inventario 
    total_productos = productos.count()
    valor_inventario = sum(p.precio * p.stock for p in productos)
    productos_stock_bajo = productos.filter(stock__lt=10).count() # Ejemplo: stock bajo si es menor de 10
    productos_agotados = productos.filter(stock=0).count()

    context = {
        'productos': productos,
        'total_productos': total_productos,
        'valor_inventario': valor_inventario,
        'productos_stock_bajo': productos_stock_bajo,
        'productos_agotados': productos_agotados,
    }
    return render(request, 'admin/inventario/Vista-inventario.html', context)




# Vista para crear un nuevo producto 
def crear_producto(request):
    if request.method == 'POST':
        form = InventarioForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, "Producto añadido exitosamente al inventario.")
            return redirect('listar_productos_tabla') # Redirige a la tabla de inventario
        else:
            messages.error(request, "Error al añadir el producto. Por favor, verifica los datos.")
    else:
        form = InventarioForm()
    return render(request, 'admin/inventario/crear_producto.html', {'form': form})




# Vista para editar un producto existente
def editar_producto(request, id):
    producto = get_object_or_404(Inventario, idinventario=id) # Obtiene el producto por su ID

    if request.method == 'POST':
        form = InventarioForm(request.POST, instance=producto)
        if form.is_valid():
            form.save()
            messages.success(request, "Producto actualizado exitosamente.")
            return redirect('listar_productos_tabla') # Redirige a la tabla de inventario
        else:
            messages.error(request, "Error al actualizar el producto. Por favor, verifica los datos.")
    else:
        form = InventarioForm(instance=producto) # Carga el formulario con los datos existentes
    return render(request, 'admin/inventario/editar_producto.html', {'form': form, 'producto': producto})




# Vista para eliminar un producto (DELETE)
def eliminar_producto(request, id):
    producto = get_object_or_404(Inventario, idinventario=id) # Obtiene el producto a eliminar
    if request.method == 'POST':
        producto.delete()
        messages.success(request, "Producto eliminado exitosamente.")
        return redirect('listar_productos_tabla') # Redirige a la tabla de inventario
    else:
        # Muestra una página de confirmación antes de eliminar
        return render(request, 'admin/inventario/eliminar_producto.html', {'producto': producto})





# NUEVA Vista de Login
def login_view(request):
    if request.user.is_authenticated:
        # Si el usuario ya está autenticado, redirige a la página principal o donde sea apropiado
        return redirect('paginaprincipal')
    if request.method == 'POST':
        form = LoginForm(request, data=request.POST) # Importante pasar request para AuthenticationForm
        if form.is_valid():
            username = form.cleaned_data.get('username')
            password = form.cleaned_data.get('password')
            user = authenticate(request, username=username, password=password)
            if user is not None:
                if user.estado == 'inactivo':
                    messages.error(request, 'Tu cuenta ha sido deshabilitada. Por favor, contacta al administrador.')
                    return render(request, 'vistas-usuario/login/login.html', {'form': form}) # Mantener el formulario
                login(request, user)
                messages.success(request, f'¡Bienvenido de nuevo, {user.usuario}!')
                return redirect('paginaprincipal') # Redirige a la página principal después del login exitoso
            else:
                messages.error(request, 'Nombre de usuario o contraseña incorrectos.')
        else:
            messages.error(request, 'Error en el formulario de login. Por favor, verifica tus credenciales.')
    else:
        form = LoginForm()
    return render(request, 'vistas-usuario/login/login.html', {'form': form}) # Renderiza login.html


# Vista de Logout
@login_required
def logout_view(request):
    logout(request)
    messages.info(request, 'Has cerrado sesión exitosamente.')
    return redirect('inicio') # Redirige a la página de inicio o login



