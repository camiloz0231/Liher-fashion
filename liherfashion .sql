-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 26-06-2025 a las 22:45:40
-- Versión del servidor: 8.4.3
-- Versión de PHP: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `liherfashion`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add carrito', 6, 'add_carrito'),
(22, 'Can change carrito', 6, 'change_carrito'),
(23, 'Can delete carrito', 6, 'delete_carrito'),
(24, 'Can view carrito', 6, 'view_carrito'),
(25, 'Can add catalogo', 7, 'add_catalogo'),
(26, 'Can change catalogo', 7, 'change_catalogo'),
(27, 'Can delete catalogo', 7, 'delete_catalogo'),
(28, 'Can view catalogo', 7, 'view_catalogo'),
(29, 'Can add categoria', 8, 'add_categoria'),
(30, 'Can change categoria', 8, 'change_categoria'),
(31, 'Can delete categoria', 8, 'delete_categoria'),
(32, 'Can view categoria', 8, 'view_categoria'),
(33, 'Can add color', 9, 'add_color'),
(34, 'Can change color', 9, 'change_color'),
(35, 'Can delete color', 9, 'delete_color'),
(36, 'Can view color', 9, 'view_color'),
(37, 'Can add envios', 10, 'add_envios'),
(38, 'Can change envios', 10, 'change_envios'),
(39, 'Can delete envios', 10, 'delete_envios'),
(40, 'Can view envios', 10, 'view_envios'),
(41, 'Can add identificacion', 11, 'add_identificacion'),
(42, 'Can change identificacion', 11, 'change_identificacion'),
(43, 'Can delete identificacion', 11, 'delete_identificacion'),
(44, 'Can view identificacion', 11, 'view_identificacion'),
(45, 'Can add inventario', 12, 'add_inventario'),
(46, 'Can change inventario', 12, 'change_inventario'),
(47, 'Can delete inventario', 12, 'delete_inventario'),
(48, 'Can view inventario', 12, 'view_inventario'),
(49, 'Can add pedidos', 13, 'add_pedidos'),
(50, 'Can change pedidos', 13, 'change_pedidos'),
(51, 'Can delete pedidos', 13, 'delete_pedidos'),
(52, 'Can view pedidos', 13, 'view_pedidos'),
(53, 'Can add reembolsos', 14, 'add_reembolsos'),
(54, 'Can change reembolsos', 14, 'change_reembolsos'),
(55, 'Can delete reembolsos', 14, 'delete_reembolsos'),
(56, 'Can view reembolsos', 14, 'view_reembolsos'),
(57, 'Can add talla', 15, 'add_talla'),
(58, 'Can change talla', 15, 'change_talla'),
(59, 'Can delete talla', 15, 'delete_talla'),
(60, 'Can view talla', 15, 'view_talla'),
(61, 'Can add usuarios', 16, 'add_usuarios'),
(62, 'Can change usuarios', 16, 'change_usuarios'),
(63, 'Can delete usuarios', 16, 'delete_usuarios'),
(64, 'Can view usuarios', 16, 'view_usuarios');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito`
--

CREATE TABLE `carrito` (
  `Idcarrito` int NOT NULL,
  `Idproducto` varchar(50) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Idtalla` varchar(50) NOT NULL,
  `Idcolor` varchar(50) NOT NULL,
  `Cantidad` bigint NOT NULL,
  `Precio` decimal(10,2) NOT NULL,
  `Cupon_Descuento` varchar(50) NOT NULL,
  `Fecha_añadido` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `catalogo`
--

CREATE TABLE `catalogo` (
  `Idproducto` int NOT NULL,
  `Producto` varchar(100) NOT NULL,
  `Idcategoria` varchar(100) NOT NULL,
  `Estado` varchar(100) NOT NULL,
  `N_variantes` bigint NOT NULL,
  `Fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `Idcategoria` varchar(100) NOT NULL,
  `Descripción` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`Idcategoria`, `Descripción`) VALUES
('Blusas', 'Blusas'),
('Camisa', 'Camisa'),
('Falda ', 'Falda'),
('faldas', 'de todo tipo'),
('Top ', 'Top');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `color`
--

CREATE TABLE `color` (
  `Idcolor` varchar(50) NOT NULL,
  `Tonalidad` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `color`
--

INSERT INTO `color` (`Idcolor`, `Tonalidad`) VALUES
('Amarillo', 'amarillo'),
('Azul', 'Azul'),
('Negro ', 'negro'),
('Rojo', 'Rojo'),
('Rosado', 'Rosado'),
('verde', 'Claro');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(6, 'appLiher', 'carrito'),
(7, 'appLiher', 'catalogo'),
(8, 'appLiher', 'categoria'),
(9, 'appLiher', 'color'),
(10, 'appLiher', 'envios'),
(11, 'appLiher', 'identificacion'),
(12, 'appLiher', 'inventario'),
(13, 'appLiher', 'pedidos'),
(14, 'appLiher', 'reembolsos'),
(15, 'appLiher', 'talla'),
(16, 'appLiher', 'usuarios'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(5, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-06-23 20:40:59.720779'),
(2, 'contenttypes', '0002_remove_content_type_name', '2025-06-23 20:40:59.875505'),
(3, 'auth', '0001_initial', '2025-06-23 20:41:00.401077'),
(4, 'auth', '0002_alter_permission_name_max_length', '2025-06-23 20:41:00.506919'),
(5, 'auth', '0003_alter_user_email_max_length', '2025-06-23 20:41:00.517732'),
(6, 'auth', '0004_alter_user_username_opts', '2025-06-23 20:41:00.531297'),
(7, 'auth', '0005_alter_user_last_login_null', '2025-06-23 20:41:00.540101'),
(8, 'auth', '0006_require_contenttypes_0002', '2025-06-23 20:41:00.546250'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2025-06-23 20:41:00.555003'),
(10, 'auth', '0008_alter_user_username_max_length', '2025-06-23 20:41:00.564950'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2025-06-23 20:41:00.578169'),
(12, 'auth', '0010_alter_group_name_max_length', '2025-06-23 20:41:00.607260'),
(13, 'auth', '0011_update_proxy_permissions', '2025-06-23 20:41:00.618436'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2025-06-23 20:41:00.631113'),
(15, 'appLiher', '0001_initial', '2025-06-23 20:41:01.220237'),
(16, 'admin', '0001_initial', '2025-06-23 20:41:01.468642'),
(17, 'admin', '0002_logentry_remove_auto_add', '2025-06-23 20:41:01.483651'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2025-06-23 20:41:01.498698'),
(19, 'sessions', '0001_initial', '2025-06-23 20:41:01.586907');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envios`
--

CREATE TABLE `envios` (
  `Idenvios` int NOT NULL,
  `Departamentos` varchar(50) NOT NULL,
  `Municipio` varchar(50) NOT NULL,
  `Tipo_direccion` varchar(50) NOT NULL,
  `Calle` varchar(50) NOT NULL,
  `Letra` varchar(50) NOT NULL,
  `Numero` bigint NOT NULL,
  `Barrio` varchar(50) NOT NULL,
  `Piso` varchar(50) NOT NULL,
  `Nombre_receptor` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `identificacion`
--

CREATE TABLE `identificacion` (
  `Id` int NOT NULL,
  `Correo_electronico` varchar(50) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Apellido` varchar(50) NOT NULL,
  `Tipo_Documento` varchar(50) NOT NULL,
  `#Documento` bigint NOT NULL,
  `Celular` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario`
--

CREATE TABLE `inventario` (
  `idinventario` int NOT NULL,
  `Producto` varchar(50) NOT NULL,
  `Idcategoria` varchar(100) NOT NULL,
  `Idcolor` varchar(50) NOT NULL,
  `Idtalla` varchar(50) NOT NULL,
  `Precio` decimal(10,2) NOT NULL,
  `Stock` bigint NOT NULL,
  `Estado` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `inventario`
--

INSERT INTO `inventario` (`idinventario`, `Producto`, `Idcategoria`, `Idcolor`, `Idtalla`, `Precio`, `Stock`, `Estado`) VALUES
(2, 'blusa', 'Blusas', 'Azul', 'M', 300.00, 2, 'agotado'),
(6, 'Falda', 'Falda ', 'verde', 'L', 799.00, 0, 'agotado'),
(8, 'Camisa', 'Top ', 'Amarillo', '38', 500.00, 23, 'disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `Idpedido` int NOT NULL,
  `Cliente` varchar(100) NOT NULL,
  `Fecha` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Estado_pedido` varchar(50) NOT NULL,
  `Metodo_pago` varchar(50) NOT NULL,
  `Total` decimal(10,2) NOT NULL,
  `Estado_pago` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reembolsos`
--

CREATE TABLE `reembolsos` (
  `idreembolso` int NOT NULL,
  `N°Pedido` varchar(50) NOT NULL,
  `Cliente` varchar(50) NOT NULL,
  `Monto` decimal(10,2) NOT NULL,
  `Estado_reembolso` varchar(50) NOT NULL,
  `Motivo` varchar(20) NOT NULL,
  `Fecha` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Metodo_pago` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `talla`
--

CREATE TABLE `talla` (
  `Idtalla` varchar(50) NOT NULL,
  `Numero` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `talla`
--

INSERT INTO `talla` (`Idtalla`, `Numero`) VALUES
('37', 37),
('38', 38),
('40', 40),
('50', 50),
('L', 32),
('M', 30);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `password` varchar(128) NOT NULL,
  `Idusuarios` int NOT NULL,
  `Usuario` varchar(50) NOT NULL,
  `Correo_electronico` varchar(100) NOT NULL,
  `Rol` varchar(50) DEFAULT NULL,
  `Estado` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`password`, `Idusuarios`, `Usuario`, `Correo_electronico`, `Rol`, `Estado`, `is_active`, `is_staff`, `is_superuser`, `date_joined`, `last_login`) VALUES
('pbkdf2_sha256$1000000$QFKIez4OIBgBdjHc05GlWK$/FBiphCoXifqj8pAcn135KfjpRwOk5kMIhllrJqrRtI=', 1, 'Santiago', 'santiagomeza092@gmail.com', 'administrador', 'Activo', 1, 1, 1, '2025-06-23 20:41:49.471883', '2025-06-26 21:24:42.627600'),
('pbkdf2_sha256$1000000$RwQGoVYLiu5GBeDdvy5dp4$Onjwt9plQahjhDYJThQB5pSw2/V/VjmnSfw0LIJMIOQ=', 2, 'manuela', 'Manuelavasquez033@gmail.com', 'usuario', 'activo', 0, 0, 0, '2025-06-23 20:58:26.588938', NULL),
('pbkdf2_sha256$1000000$q5ipbSSAsfTZcLyI5I5Eh1$OAIXGFcNZLCq5s/+6t5Hz+3LRQ/pI1aMEbWseEUL0KE=', 3, 'simon', 'simonmontoya@gmail.com', 'administrador', 'activo', 1, 0, 0, '2025-06-23 22:02:17.644607', NULL),
('pbkdf2_sha256$1000000$n6JcdRJnog3cp2AbVLB9Sw$oJLaHECdPKbSTxUYmc97R65WVxJcxPrmzyvaTbKrR1g=', 4, 'carolina', 'anacorrea66@gmail.com', 'administrador', 'activo', 0, 0, 0, '2025-06-23 22:06:26.711594', NULL),
('pbkdf2_sha256$1000000$AuTopwe1xUioAN12ylYIto$qpTOpcQu0KgYHo6mHQLNU3N4r/eM3eXaE+CUUio2wRM=', 5, 'felipe', 'Felipemeza@gmail.com', 'administrador', 'inactivo', 1, 0, 0, '2025-06-25 23:20:00.199729', NULL),
('pbkdf2_sha256$1000000$8UBbwrKhIoDCeFwLTjw3RO$psNEDnCJijpM9rLl+ffxLxv/KWJWsMHRPiMqrqzn3uk=', 6, 'pepe', 'Pepe@gmail.com', 'usuario', 'activo', 0, 0, 0, '2025-06-26 03:03:15.484103', '2025-06-26 03:03:34.310432'),
('pbkdf2_sha256$1000000$yirhuJSezDMQbJSPRwXoxb$wD8+zdgMyxb9oc8Y+hp7/1CQLDuHLqzh/NXF97JTVnE=', 7, 'lISDEY', 'lISDEYS@GMAIL.COM', 'administrador', 'activo', 1, 0, 0, '2025-06-26 19:12:58.007700', NULL),
('pbkdf2_sha256$1000000$aMFqVkrpTK6LfyaGTK1sQq$XCzvei3PlxsfRb1fJFZA9LPiWeZ3ZunYZMClmLYxQ+Q=', 8, 'mariana', 'mariana@gmail.com', 'administrador', 'activo', 1, 0, 0, '2025-06-26 21:13:57.192937', NULL),
('pbkdf2_sha256$1000000$3j3vWDpDX6tLlg7EQ9G8yk$rLa7RZ2C0X9Ww5wImShIiLmcZYSehtQP9lfa0HhuInM=', 9, 'emily', 'emi@gmail.com', 'administrador', 'activo', 1, 0, 0, '2025-06-26 21:20:15.758248', NULL),
('pbkdf2_sha256$1000000$ucXKnwtVHW6XPHyuUVzLen$h/VI79S2FmyFj+XLgSese9Fxq2JjUQhl1KnUP1tkIYs=', 10, 'ñengo', 'ñengoflow@gmail.com', 'administrador', 'activo', 1, 0, 0, '2025-06-26 21:25:45.551980', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios_groups`
--

CREATE TABLE `usuarios_groups` (
  `id` bigint NOT NULL,
  `usuarios_id` int NOT NULL,
  `group_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios_user_permissions`
--

CREATE TABLE `usuarios_user_permissions` (
  `id` bigint NOT NULL,
  `usuarios_id` int NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD PRIMARY KEY (`Idcarrito`),
  ADD UNIQUE KEY `Idproducto` (`Idproducto`),
  ADD UNIQUE KEY `Idtalla` (`Idtalla`),
  ADD UNIQUE KEY `Idcolor` (`Idcolor`);

--
-- Indices de la tabla `catalogo`
--
ALTER TABLE `catalogo`
  ADD PRIMARY KEY (`Idproducto`),
  ADD UNIQUE KEY `Idcategoria` (`Idcategoria`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD UNIQUE KEY `Idcategoria` (`Idcategoria`);

--
-- Indices de la tabla `color`
--
ALTER TABLE `color`
  ADD UNIQUE KEY `Idcolor` (`Idcolor`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_usuarios_Idusuarios` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `envios`
--
ALTER TABLE `envios`
  ADD PRIMARY KEY (`Idenvios`),
  ADD UNIQUE KEY `Departamento` (`Departamentos`),
  ADD UNIQUE KEY `Municipio` (`Municipio`);

--
-- Indices de la tabla `identificacion`
--
ALTER TABLE `identificacion`
  ADD PRIMARY KEY (`Id`);

--
-- Indices de la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD PRIMARY KEY (`idinventario`),
  ADD UNIQUE KEY `Idcategoria` (`Idcategoria`),
  ADD UNIQUE KEY `Idcolor` (`Idcolor`),
  ADD UNIQUE KEY `Idtalla` (`Idtalla`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`Idpedido`);

--
-- Indices de la tabla `reembolsos`
--
ALTER TABLE `reembolsos`
  ADD PRIMARY KEY (`idreembolso`),
  ADD UNIQUE KEY `N°Pedido` (`N°Pedido`);

--
-- Indices de la tabla `talla`
--
ALTER TABLE `talla`
  ADD UNIQUE KEY `Idtalla` (`Idtalla`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`Idusuarios`),
  ADD UNIQUE KEY `Usuario` (`Usuario`),
  ADD UNIQUE KEY `Correo_electronico` (`Correo_electronico`);

--
-- Indices de la tabla `usuarios_groups`
--
ALTER TABLE `usuarios_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuarios_groups_usuarios_id_group_id_d3682510_uniq` (`usuarios_id`,`group_id`),
  ADD KEY `usuarios_groups_group_id_18c61092_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `usuarios_user_permissions`
--
ALTER TABLE `usuarios_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuarios_user_permission_usuarios_id_permission_i_0cd0bc89_uniq` (`usuarios_id`,`permission_id`),
  ADD KEY `usuarios_user_permis_permission_id_af615ca1_fk_auth_perm` (`permission_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de la tabla `carrito`
--
ALTER TABLE `carrito`
  MODIFY `Idcarrito` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `catalogo`
--
ALTER TABLE `catalogo`
  MODIFY `Idproducto` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `envios`
--
ALTER TABLE `envios`
  MODIFY `Idenvios` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `identificacion`
--
ALTER TABLE `identificacion`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inventario`
--
ALTER TABLE `inventario`
  MODIFY `idinventario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `Idpedido` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reembolsos`
--
ALTER TABLE `reembolsos`
  MODIFY `idreembolso` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `Idusuarios` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `usuarios_groups`
--
ALTER TABLE `usuarios_groups`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios_user_permissions`
--
ALTER TABLE `usuarios_user_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`Idcolor`) REFERENCES `color` (`Idcolor`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `carrito_ibfk_2` FOREIGN KEY (`Idtalla`) REFERENCES `talla` (`Idtalla`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_usuarios_Idusuarios` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`Idusuarios`);

--
-- Filtros para la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD CONSTRAINT `inventario_ibfk_1` FOREIGN KEY (`Idcategoria`) REFERENCES `categoria` (`Idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `inventario_ibfk_2` FOREIGN KEY (`Idcolor`) REFERENCES `color` (`Idcolor`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `inventario_ibfk_3` FOREIGN KEY (`Idtalla`) REFERENCES `talla` (`Idtalla`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `usuarios_groups`
--
ALTER TABLE `usuarios_groups`
  ADD CONSTRAINT `usuarios_groups_group_id_18c61092_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `usuarios_groups_usuarios_id_a9fa29e6_fk_usuarios_Idusuarios` FOREIGN KEY (`usuarios_id`) REFERENCES `usuarios` (`Idusuarios`);

--
-- Filtros para la tabla `usuarios_user_permissions`
--
ALTER TABLE `usuarios_user_permissions`
  ADD CONSTRAINT `usuarios_user_permis_permission_id_af615ca1_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `usuarios_user_permis_usuarios_id_cdb60ce9_fk_usuarios_` FOREIGN KEY (`usuarios_id`) REFERENCES `usuarios` (`Idusuarios`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
