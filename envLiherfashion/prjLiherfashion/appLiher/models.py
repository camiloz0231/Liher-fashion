# appLiher/models.py (Actualizado con correcciones para el campo 'Descripción')

# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey and OneToOneField has `on_delete` set to the desired behavior
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from django.db import models
from django.contrib.auth.models import AbstractBaseUser, BaseUserManager, PermissionsMixin
from django.utils import timezone # Importar timezone


class Carrito(models.Model):
    idcarrito = models.AutoField(db_column='Idcarrito', primary_key=True)  # Field name made lowercase.
    idproducto = models.CharField(db_column='Idproducto', unique=True, max_length=50)  # Field name made lowercase.
    nombre = models.CharField(db_column='Nombre', max_length=50)  # Field name made lowercase.
    # Se mantiene OneToOneField si un producto en el carrito tiene una talla y color específico
    idtalla = models.OneToOneField('Talla', models.DO_NOTHING, db_column='Idtalla')  # Field name made lowercase.
    idcolor = models.OneToOneField('Color', models.DO_NOTHING, db_column='Idcolor')  # Field name made lowercase.
    cantidad = models.BigIntegerField(db_column='Cantidad')  # Field name made lowercase.
    precio = models.DecimalField(db_column='Precio', max_digits=10, decimal_places=2)  # Field name made lowercase.
    cupon_descuento = models.CharField(db_column='Cupon_Descuento', max_length=50)  # Field name made lowercase.
    fecha_añadido = models.DateTimeField(db_column='Fecha_aadido')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'carrito'


class Catalogo(models.Model):
    idproducto = models.AutoField(db_column='Idproducto', primary_key=True)  # Field name made lowercase.
    producto = models.CharField(db_column='Producto', max_length=100)  # Field name made lowercase.
    idcategoria = models.CharField(db_column='Idcategoria', unique=True, max_length=100)  # Field name made lowercase.
    estado = models.CharField(db_column='Estado', max_length=100)  # Field name made lowercase.
    n_variantes = models.BigIntegerField(db_column='N_variantes')  # Field name made lowercase.
    fecha_creacion = models.DateTimeField(db_column='Fecha_creacion')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'catalogo'


class Categoria(models.Model):
    # Aquí asumo que idcategoria es la clave primaria y es un VARCHAR en la DB
    # Si es un AutoField en la DB, entonces debería ser models.AutoField(primary_key=True)
    # y la columna debería ser 'idcategoria'
    idcategoria = models.CharField(db_column='Idcategoria', unique=True, max_length=100, primary_key=True)  # MODIFICADO: Añadido primary_key=True
    # CORREGIDO: Cambiado 'Descripcin' a 'Descripción' para que coincida con el nombre real de la columna en la BD
    descripcion = models.CharField(db_column='Descripción', max_length=100)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'categoria'
    def __str__(self):
        return self.descripcion # MODIFICADO: Retorna la descripción para mejor visualización en formularios


class Color(models.Model):
    # Aquí asumo que idcolor es la clave primaria y es un VARCHAR en la DB
    idcolor = models.CharField(db_column='Idcolor', unique=True, max_length=50, primary_key=True)  # MODIFICADO: Añadido primary_key=True
    tonalidad = models.CharField(db_column='Tonalidad', max_length=50)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'color'
    def __str__(self):
        return self.tonalidad # MODIFICADO: Retorna la tonalidad para mejor visualización en formularios


class Envios(models.Model):
    idenvios = models.AutoField(db_column='Idenvios', primary_key=True)  # Field name made lowercase.
    departamentos = models.CharField(db_column='Departamentos', unique=True, max_length=50)  # Field name made lowercase.
    municipio = models.CharField(db_column='Municipio', unique=True, max_length=50)  # Field name made lowercase.
    tipo_direccion = models.CharField(db_column='Tipo_direccion', max_length=50)  # Field name made lowercase.
    calle = models.CharField(db_column='Calle', max_length=50)  # Field name made lowercase.
    letra = models.CharField(db_column='Letra', max_length=50)  # Field name made lowercase.
    numero = models.BigIntegerField(db_column='Numero')  # Field name made lowercase.
    barrio = models.CharField(db_column='Barrio', max_length=50)  # Field name made lowercase.
    piso = models.CharField(db_column='Piso', max_length=50)  # Field name made lowercase.
    nombre_receptor = models.CharField(db_column='Nombre_receptor', max_length=50)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'envios'


class Identificacion(models.Model):
    id = models.AutoField(db_column='Id', primary_key=True)  # Field name made lowercase.
    correo_electronico = models.CharField(db_column='Correo_electronico', max_length=50)  # Field name made lowercase.
    nombre = models.CharField(db_column='Nombre', max_length=50)  # Field name made lowercase.
    apellido = models.CharField(db_column='Apellido', max_length=50)  # Field name made lowercase.
    tipo_documento = models.CharField(db_column='Tipo_Documento', max_length=50)  # Field name made lowercase.
    field_documento = models.BigIntegerField(db_column='#Documento')  # Field name made lowercase. Field renamed to remove unsuitable characters. Field renamed because it started with '_'.
    celular = models.BigIntegerField(db_column='Celular')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'identificacion'


class Inventario(models.Model):
    idinventario = models.AutoField(primary_key=True)
    producto = models.CharField(db_column='Producto', max_length=50)  # Field name made lowercase.
    # MODIFICADO: Cambiado a ForeignKey para permitir múltiples productos con la misma categoría
    # y especificado to_field para enlazar con idcategoria si no es el PK por defecto 'id'
    idcategoria = models.ForeignKey(Categoria, models.DO_NOTHING, db_column='Idcategoria', to_field='idcategoria')
    # MODIFICADO: Cambiado a ForeignKey
    idcolor = models.ForeignKey(Color, models.DO_NOTHING, db_column='Idcolor', to_field='idcolor')
    # MODIFICADO: Cambiado a ForeignKey
    idtalla = models.ForeignKey('Talla', models.DO_NOTHING, db_column='Idtalla', to_field='idtalla')
    precio = models.DecimalField(db_column='Precio', max_digits=10, decimal_places=2)  # Field name made lowercase.
    stock = models.BigIntegerField(db_column='Stock')  # Field name made lowercase.
    estado = models.CharField(db_column='Estado', max_length=20)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'inventario'
    def __str__(self):
        return self.producto


class Pedidos(models.Model):
    idpedido = models.AutoField(db_column='Idpedido', primary_key=True)  # Field name made lowercase.
    cliente = models.CharField(db_column='Cliente', max_length=100)  # Field name made lowercase.
    fecha = models.DateTimeField(db_column='Fecha')  # Field name made lowercase.
    estado_pedido = models.CharField(db_column='Estado_pedido', max_length=50)  # Field name made lowercase.
    metodo_pago = models.CharField(db_column='Metodo_pago', max_length=50)  # Field name made lowercase.
    total = models.DecimalField(db_column='Total', max_digits=10, decimal_places=2)  # Field name made lowercase.
    estado_pago = models.CharField(db_column='Estado_pago', max_length=50)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'pedidos'


class Reembolsos(models.Model):
    idreembolso = models.AutoField(primary_key=True)
    n_pedido = models.CharField(db_column='NPedido', unique=True, max_length=50)  # Field name made lowercase. Field renamed to remove unsuitable characters.
    cliente = models.CharField(db_column='Cliente', max_length=50)  # Field name made lowercase.
    monto = models.DecimalField(db_column='Monto', max_digits=10, decimal_places=2)  # Field name made lowercase.
    estado_reembolso = models.CharField(db_column='Estado_reembolso', max_length=50)  # Field name made lowercase.
    motivo = models.CharField(db_column='Motivo', max_length=20)  # Field name made lowercase.
    fecha = models.DateTimeField(db_column='Fecha')  # Field name made lowercase.
    metodo_pago = models.CharField(db_column='Metodo_pago', max_length=50)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'reembolsos'


class Talla(models.Model):
    # Aquí asumo que idtalla es la clave primaria y es un VARCHAR en la DB
    idtalla = models.CharField(db_column='Idtalla', unique=True, max_length=50, primary_key=True)  # MODIFICADO: Añadido primary_key=True
    numero = models.BigIntegerField(db_column='Numero')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'talla'
    def __str__(self):
        return str(self.numero) # MODIFICADO: Retorna el número de talla como string


# --- Clase UserManager personalizada para tu modelo Usuarios ---
class UserManager(BaseUserManager):
    def create_user(self, correo_electronico, usuario, password=None, **extra_fields):
        if not correo_electronico:
            raise ValueError('El usuario debe tener un correo electrónico')
        if not usuario:
            raise ValueError('El usuario debe tener un nombre de usuario')

        user = self.model(
            correo_electronico=self.normalize_email(correo_electronico),
            usuario=usuario,
            **extra_fields
        )
        user.set_password(password)
        user.save(using=self._db)
        return user

    def create_superuser(self, correo_electronico, usuario, password=None, **extra_fields):
        extra_fields.setdefault('is_staff', True)
        extra_fields.setdefault('is_superuser', True)
        extra_fields.setdefault('is_active', True)

        if extra_fields.get('is_staff') is not True:
            raise ValueError('El superusuario debe tener is_staff=True.')
        if extra_fields.get('is_superuser') is not True:
            raise ValueError('El superusuario debe tener is_superuser=True.')

        return self.create_user(correo_electronico, usuario, password, **extra_fields)


# --- Tu Clase Usuarios modificada ---
class Usuarios(AbstractBaseUser, PermissionsMixin):
    idusuarios = models.AutoField(db_column='Idusuarios', primary_key=True)
    usuario = models.CharField(db_column='Usuario', max_length=50, unique=True)
    correo_electronico = models.CharField(db_column='Correo_electronico', max_length=100, unique=True)
    rol = models.CharField(db_column='Rol', max_length=50, blank=True, null=True, default='administrador')
    estado = models.CharField(db_column='Estado', max_length=50, blank=True, null=True, default='activo')

    is_active = models.BooleanField(default=True)
    is_staff = models.BooleanField(default=False)
    is_superuser = models.BooleanField(default=False)
    date_joined = models.DateTimeField(default=timezone.now)
    last_login = models.DateTimeField(blank=True, null=True)

    objects = UserManager()

    USERNAME_FIELD = 'usuario'
    REQUIRED_FIELDS = ['correo_electronico']

    # *** AÑADE/MODIFICA ESTAS LÍNEAS ***
    # Estas líneas son las que vienen por defecto con PermissionsMixin,
    # pero a veces es necesario especificarlas explícitamente si hay conflictos
    # o si quieres nombres de tabla personalizados.
    # Aquí estamos usando los nombres por defecto que Django usaría si no heredaramos de PermissionsMixin
    # y los añadimos explícitamente para asegurar que Django cree estas tablas correctamente.

    # Nota: 'auth.Group' y 'auth.Permission' son los modelos por defecto de Django.
    # related_name='user_set' y related_name='user_set' son los valores por defecto
    # de AbstractUser. No uses 'usuarios_set' para evitar conflictos si tienes otros modelos
    # que usan "user" en su related_name.

    groups = models.ManyToManyField(
        'auth.Group',
        verbose_name='groups',
        blank=True,
        help_text='The groups this user belongs to. A user will get all permissions granted to each of their groups.',
        related_name='usuarios_set', # Usar un related_name único para evitar conflictos
        related_query_name='usuario',
        # No se especifica 'db_table' aquí, Django lo generará como 'appLiher_usuarios_groups'
    )
    user_permissions = models.ManyToManyField(
        'auth.Permission',
        verbose_name='user permissions',
        blank=True,
        help_text='Specific permissions for this user.',
        related_name='usuarios_set', # Usar un related_name único
        related_query_name='usuario',
        # No se especifica 'db_table' aquí, Django lo generará como 'appLiher_usuarios_user_permissions'
    )

    class Meta:
        managed = True
        db_table = 'usuarios'

    def __str__(self):
        return self.usuario
