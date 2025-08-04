from django import forms
from .models import Usuarios, Inventario, Categoria, Color, Talla
from django.contrib.auth.forms import AuthenticationForm # Importar AuthenticationForm

# INGRESAR UN USUARIO EN LA TABLA REGISTROS
class UsuarioRegistroForm(forms.ModelForm):
    # Campo para la contraseña, usa PasswordInput para ocultarla
    password = forms.CharField(widget=forms.PasswordInput(attrs={'placeholder': 'Ingrese su contraseña'}), label='Contraseña')

    class Meta:
        model = Usuarios
        # Campos a mostrar en el formulario de registro.
        # Django se encarga de is_active, is_staff, is_superuser, etc., con valores por defecto.
        fields = ['usuario', 'correo_electronico', 'password']
        widgets = {
            'usuario': forms.TextInput(attrs={'placeholder': 'Ingrese su nombre de usuario'}),
            'correo_electronico': forms.TextInput(attrs={'placeholder': 'Ingrese su correo'}),
        }
        labels = {
            'usuario': 'Usuario',
            'correo_electronico': 'Correo Electrónico',
        }

class UsuarioUpdateForm(forms.ModelForm):
    class Meta:
        model = Usuarios
        # Campos que se pueden editar en el formulario de actualización.
        # La contraseña se maneja aparte.
        fields = ['usuario', 'correo_electronico', 'rol', 'estado', 'is_active', 'is_staff', 'is_superuser'] # Agregué is_superuser
        widgets = {
            'usuario': forms.TextInput(attrs={'placeholder': 'Nombre de Usuario'}),
            'correo_electronico': forms.TextInput(attrs={'placeholder': 'Correo Electrónico'}),
            'rol': forms.TextInput(attrs={'placeholder': 'Rol del Usuario'}),
            'estado': forms.TextInput(attrs={'placeholder': 'Estado del Usuario'}),
        }
        labels = {
            'usuario': 'Usuario',
            'correo_electronico': 'Correo Electrónico',
            'rol': 'Rol',
            'estado': 'Estado',
            'is_active': 'Activo',
            'is_staff': 'Es Staff',
            'is_superuser': 'Es Superusuario', # Nuevo label
        }



# Nuevo formulario para el login
class LoginForm(AuthenticationForm):
    username = forms.CharField(widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Nombre de Usuario'}))
    password = forms.CharField(widget=forms.PasswordInput(attrs={'class': 'form-control', 'placeholder': 'Contraseña'}))

    class Meta:
        model = Usuarios # No es estrictamente necesario, pero ayuda a Django a inferir el modelo de usuario
        fields = ['username', 'password']



#Inventario 

from django import forms
from .models import Inventario, Categoria, Color, Talla

# Este es el formulario para el modelo Inventario
class InventarioForm(forms.ModelForm):
    # Sobrescribe los campos ForeignKey para usar un widget Select
    idcategoria = forms.ModelChoiceField(
        queryset=Categoria.objects.all(),
        empty_label="Selecciona una categoría",
        widget=forms.Select(attrs={'class': 'form-control'})
    )
    idcolor = forms.ModelChoiceField(
        queryset=Color.objects.all(),
        empty_label="Selecciona un color",
        widget=forms.Select(attrs={'class': 'form-control'})
    )
    idtalla = forms.ModelChoiceField(
        queryset=Talla.objects.all(),
        empty_label="Selecciona una talla",
        widget=forms.Select(attrs={'class': 'form-control'})
    )
    
    # Campo 'estado' con opciones predefinidas para evitar errores de tipeo
    ESTADO_CHOICES = [
        ('disponible', 'Disponible'),
        ('agotado', 'Agotado'),
        ('stock_bajo', 'Stock Bajo'),
        ('inactivo', 'Inactivo'),
    ]
    estado = forms.ChoiceField(
        choices=ESTADO_CHOICES,
        widget=forms.Select(attrs={'class': 'form-control'})
    )

    class Meta:
        model = Inventario
        # Define los campos que se incluirán en el formulario
        fields = [
            'producto',
            'idcategoria',
            'idcolor',
            'idtalla',
            'precio',
            'stock',
            'estado'
        ]
        # Añade widgets para aplicar clases CSS y mejorar la apariencia
        widgets = {
            'producto': forms.TextInput(attrs={'class': 'form-control'}),
            'precio': forms.NumberInput(attrs={'class': 'form-control', 'step': '0.01'}),
            'stock': forms.NumberInput(attrs={'class': 'form-control'}),
        }
        # Etiquetas personalizadas para los campos (opcional, pero mejora la UX)
        labels = {
            'producto': 'Nombre del Producto',
            'idcategoria': 'Categoría',
            'idcolor': 'Color',
            'idtalla': 'Talla',
            'precio': 'Precio',
            'stock': 'Stock',
            'estado': 'Estado',
        }