-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-07-2025 a las 04:23:51
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `prfinal`
--

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `compra_productos_tienda`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `compra_productos_tienda` (
`NIT` int(11)
,`NOMBRE` varchar(30)
,`PROMEDIOCOMPRA` double
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `despacho`
--

CREATE TABLE `despacho` (
  `IDDESPACHO` int(11) NOT NULL,
  `FECHA` date NOT NULL,
  `NIT` int(11) NOT NULL,
  `IDEMPLEADO` int(11) NOT NULL,
  `IDPEDIDO` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `despacho`
--

INSERT INTO `despacho` (`IDDESPACHO`, `FECHA`, `NIT`, `IDEMPLEADO`, `IDPEDIDO`) VALUES
(1, '2025-06-18', 900123456, 5, 1),
(2, '2025-06-19', 900456789, 12, 1),
(3, '2025-06-18', 900345678, 9, 2),
(4, '2025-06-18', 900789012, 18, 2),
(5, '2025-06-24', 900901234, 3, 3),
(6, '2025-06-25', 900890123, 22, 3),
(7, '2025-06-25', 900567890, 7, 4),
(8, '2025-06-26', 900678901, 14, 4),
(9, '2025-06-27', 900789012, 11, 4),
(10, '2025-06-27', 901678901, 24, 5),
(11, '2025-06-29', 900901234, 2, 5),
(12, '2025-06-28', 901123456, 20, 6),
(13, '2025-06-28', 901234567, 17, 6),
(14, '2025-07-02', 900345678, 6, 7),
(15, '2025-07-02', 900901234, 13, 7),
(16, '2025-07-02', 900456789, 4, 8),
(17, '2025-07-02', 901012345, 25, 8),
(18, '2025-07-02', 900567890, 15, 9),
(19, '2025-07-02', 901456789, 10, 9),
(20, '2025-07-03', 901789012, 23, 9),
(21, '2025-07-03', 902012345, 8, 10),
(22, '2025-07-04', 901890123, 16, 10),
(23, '2025-07-05', 900678901, 1, 10),
(24, '2025-07-05', 900789012, 19, 10),
(25, '2025-07-04', 900123456, 21, 11),
(26, '2025-07-04', 900789012, 5, 11),
(27, '2025-07-04', 901678901, 9, 12),
(28, '2025-07-06', 900234567, 17, 12),
(29, '2025-07-05', 900890123, 13, 13),
(30, '2025-07-06', 901901234, 2, 13),
(31, '2025-07-07', 900890123, 7, 14),
(32, '2025-07-06', 901345678, 15, 14),
(33, '2025-07-09', 900678901, 24, 15),
(34, '2025-07-08', 900123456, 12, 15),
(35, '2025-07-05', 900234567, 8, 16),
(36, '2025-07-07', 901567890, 14, 17),
(37, '2025-07-07', 900678901, 11, 18),
(38, '2025-07-06', 901012345, 3, 19),
(39, '2025-07-09', 901901234, 20, 19),
(40, '2025-07-07', 900890123, 4, 20),
(41, '2025-07-08', 902012345, 23, 20);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `despachos_periodotiempo`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `despachos_periodotiempo` (
`TIENDA` varchar(30)
,`FECHA` date
,`TOTAL_DESPACHOS` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `dinero_gastado_por_usuario`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `dinero_gastado_por_usuario` (
`NOMBRE` varchar(30)
,`TotalGastado` double
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `dinero_recaudado_tiendas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `dinero_recaudado_tiendas` (
`TIENDA` varchar(30)
,`NIT` int(11)
,`TOTAL_RECAUDADO` double
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direccion_usuario`
--

CREATE TABLE `direccion_usuario` (
  `IDDIRECCION` int(11) NOT NULL,
  `CALLE_CARRERA` varchar(30) NOT NULL,
  `NUMERO` varchar(30) NOT NULL,
  `BARRIO` varchar(30) NOT NULL,
  `CIUDAD` varchar(30) NOT NULL,
  `DEPARTAMENTO` varchar(30) NOT NULL,
  `CEDULA` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `direccion_usuario`
--

INSERT INTO `direccion_usuario` (`IDDIRECCION`, `CALLE_CARRERA`, `NUMERO`, `BARRIO`, `CIUDAD`, `DEPARTAMENTO`, `CEDULA`) VALUES
(1, 'Carrera 23', '45-67', 'Centro', 'Manizales', 'Caldas', 1012345678),
(2, 'Calle 19', '12-34', 'Laureles', 'Medellín', 'Antioquia', 1023456789),
(3, 'Carrera 24', '18-22', 'San Fernando', 'Cali', 'Valle del Cauca', 1034567890),
(4, 'Calle 65', '27-10', 'Fátima', 'Manizales', 'Caldas', 1045678901),
(5, 'Carrera 20', '10-50', 'Cuba', 'Pereira', 'Risaralda', 1056789012),
(6, 'Calle 33', '22-45', 'Palermo', 'Armenia', 'Quindío', 1067890123),
(7, 'Carrera 25', '60-11', 'El Poblado', 'Medellín', 'Antioquia', 1078901234),
(8, 'Calle 50', '14-78', 'Versalles', 'Cali', 'Valle del Cauca', 1089012345),
(9, 'Carrera 16', '28-30', 'Cabecera', 'Bucaramanga', 'Santander', 1090123456),
(10, 'Calle 55', '21-40', 'Alto Prado', 'Barranquilla', 'Atlántico', 1101234567),
(11, 'Carrera 21', '45-23', 'La Enea', 'Manizales', 'Caldas', 1112345678),
(12, 'Calle 48', '18-20', 'San Joaquín', 'Medellín', 'Antioquia', 1123456789),
(13, 'Carrera 30', '16-25', 'La Flora', 'Cali', 'Valle del Cauca', 1134567890),
(14, 'Calle 12', '30-15', 'Chipre', 'Manizales', 'Caldas', 1145678901),
(15, 'Carrera 28', '14-50', 'Boston', 'Medellín', 'Antioquia', 1156789012),
(16, 'Calle 70', '23-15', 'Providencia', 'Armenia', 'Quindío', 1167890123),
(17, 'Carrera 19', '10-80', 'Centenario', 'Pereira', 'Risaralda', 1178901234),
(18, 'Calle 60', '45-22', 'Mutis', 'Bucaramanga', 'Santander', 1189012345),
(19, 'Carrera 22', '32-18', 'El Prado', 'Barranquilla', 'Atlántico', 1190123456),
(20, 'Calle 42', '15-60', 'Villa María', 'Manizales', 'Caldas', 1201234567),
(21, 'Carrera 23', '15-40', 'Palermo', 'Manizales', 'Caldas', 1012345678),
(22, 'Calle 14', '24-50', 'Belén', 'Medellín', 'Antioquia', 1023456789),
(23, 'Carrera 31', '10-22', 'Ciudad Jardín', 'Cali', 'Valle del Cauca', 1034567890),
(24, 'Calle 51', '12-10', 'Villahermosa', 'Manizales', 'Caldas', 1045678901),
(25, 'Carrera 29', '14-45', 'Pinares', 'Pereira', 'Risaralda', 1056789012),
(26, 'Calle 25', '20-12', 'La Castellana', 'Armenia', 'Quindío', 1067890123),
(27, 'Carrera 18', '70-21', 'La América', 'Medellín', 'Antioquia', 1078901234),
(28, 'Calle 68', '14-33', 'El Peñón', 'Cali', 'Valle del Cauca', 1089012345),
(29, 'Carrera 26', '28-15', 'Provenza', 'Bucaramanga', 'Santander', 1090123456),
(30, 'Calle 11', '40-70', 'Ciudadela 20 de Julio', 'Barranquilla', 'Atlántico', 1101234567),
(31, 'Carrera 32', '16-78', 'La Enea', 'Manizales', 'Caldas', 1112345678),
(32, 'Calle 57', '12-56', 'Buenos Aires', 'Medellín', 'Antioquia', 1123456789),
(33, 'Carrera 12', '48-30', 'Santa Mónica', 'Cali', 'Valle del Cauca', 1134567890),
(34, 'Calle 36', '20-40', 'Villahermosa', 'Manizales', 'Caldas', 1145678901),
(35, 'Carrera 40', '25-60', 'Alamos', 'Pereira', 'Risaralda', 1156789012);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `IDEMPLEADO` int(11) NOT NULL,
  `NOMBRE` varchar(30) NOT NULL,
  `CORREO` varchar(30) NOT NULL,
  `DIRECCION` varchar(30) NOT NULL,
  `TELEFONO` varchar(30) NOT NULL,
  `NIT` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`IDEMPLEADO`, `NOMBRE`, `CORREO`, `DIRECCION`, `TELEFONO`, `NIT`) VALUES
(1, 'Laura Gómez', 'laura@superalim.com', 'Calle 11 # 16-3', '6013111111', 900123456),
(2, 'Carlos Ríos', 'carlos@modaur.com', 'Carrera 8 # 46-10', '6013222222', 900234567),
(3, 'Marta Pérez', 'marta@electrohogar.com', 'Calle 51 # 31-5', '6013334444', 900345678),
(4, 'Juan Rodríguez', 'juan@mercadop.com', 'Avenida 68 # 21-5', '6013444444', 900456789),
(5, 'Sofía Muñoz', 'sofia@tecnoplus.com', 'Calle 73 # 13-4', '6013555555', 900567890),
(6, 'Pedro López', 'pedro@ropayestilo.com', 'Carrera 31 # 61-2', '6013666666', 900678901),
(7, 'Diana Herrera', 'diana@bodegacentral.com', 'Diagonal 41 # 3-20', '6013777777', 900789012),
(8, 'Julio Castaño', 'julio@ferreteria21.com', 'Calle 66 # 14-6', '6013888888', 900890123),
(9, 'Angela Ruiz', 'angela@papeleriacreativa.com', 'Carrera 16 # 81-5', '6013999999', 900901234),
(10, 'Camilo Díaz', 'camilo@naturista.com', 'Transversal 18 # 20-7', '6013010101', 901012345),
(11, 'Tatiana Vargas', 'tatiana@jugueteria.com', 'Calle 21 # 20-5', '6013212121', 901123456),
(12, 'Diego Benítez', 'diego@supermercadosur.com', 'Carrera 51 # 71-3', '6013313131', 901234567),
(13, 'Viviana Rojas', 'viviana@librerialetras.com', 'Calle 33 # 17-1', '6013414141', 901345678),
(14, 'Esteban Castro', 'esteban@calzadomoderno.com', 'Avenida 2 # 13-2', '6013515151', 901456789),
(15, 'Natalia Pardo', 'natalia@perfumeriaelegance.com', 'Carrera 19 # 53-6', '6013616161', 901567890),
(16, 'Oscar Medina', 'oscar@mascotasfelices.com', 'Calle 13 # 23-2', '6013717171', 901678901),
(17, 'Sandra Torres', 'sandra@deportestotal.com', 'Carrera 23 # 59-4', '6013818181', 901789012),
(18, 'Lina Vélez', 'lina@accesoriosbelleza.com', 'Calle 46 # 11-5', '6013920192', 901890123),
(19, 'Felipe Marín', 'felipe@hogarydecoracion.com', 'Carrera 25 # 73-3', '6013020202', 901901234),
(20, 'Patricia Niño', 'patricia@cafegourmet.com', 'Calle 56 # 34-7', '6013121212', 902012345),
(21, 'Andrea Silva', 'andrea@superalim.com', 'Calle 12 # 17-4', '6013112121', 900123456),
(22, 'Ricardo Salazar', 'ricardo@mercadop.com', 'Avenida 68 # 22-7', '6013445555', 900456789),
(23, 'Clara Molina', 'clara@tecnoplus.com', 'Calle 74 # 14-2', '6013556666', 900567890),
(24, 'Fabián Cárdenas', 'fabian@naturista.com', 'Transversal 19 # 21-3', '6013011111', 901012345),
(25, 'Pablo Arango', 'pablo@supermercadosur.com', 'Carrera 52 # 72-4', '6013314141', 901234567);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `empleados_despachos`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `empleados_despachos` (
`IDDESPACHO` int(11)
,`NOMBRE_EMPLEADO` varchar(30)
,`NOMBRE_TIENDADESPACHADA` varchar(30)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `infodespacho`
--

CREATE TABLE `infodespacho` (
  `IDDESPACHO` int(11) NOT NULL,
  `IDPRODUCTO` int(11) NOT NULL,
  `NIT` int(11) NOT NULL,
  `CANTIDAD` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `infodespacho`
--

INSERT INTO `infodespacho` (`IDDESPACHO`, `IDPRODUCTO`, `NIT`, `CANTIDAD`) VALUES
(1, 1, 900123456, 1),
(2, 2, 900456789, 1),
(3, 1, 900345678, 1),
(4, 3, 900789012, 1),
(5, 1, 900901234, 1),
(6, 3, 900890123, 2),
(7, 2, 900567890, 2),
(8, 3, 900678901, 1),
(9, 4, 900789012, 1),
(10, 1, 901678901, 1),
(11, 2, 900901234, 1),
(12, 1, 901123456, 1),
(13, 3, 901234567, 1),
(14, 2, 900345678, 1),
(15, 2, 900901234, 1),
(16, 4, 900456789, 2),
(17, 1, 901012345, 1),
(18, 3, 900567890, 2),
(19, 2, 901456789, 1),
(20, 2, 901789012, 2),
(21, 2, 902012345, 1),
(22, 1, 901890123, 1),
(23, 1, 900678901, 1),
(24, 4, 900789012, 1),
(25, 2, 900123456, 2),
(26, 3, 900789012, 1),
(27, 3, 901678901, 1),
(28, 2, 900234567, 1),
(29, 1, 900890123, 1),
(30, 2, 901901234, 2),
(31, 3, 900890123, 2),
(32, 3, 901345678, 1),
(33, 3, 900678901, 1),
(34, 4, 900123456, 1),
(35, 1, 900234567, 1),
(35, 3, 900234567, 1),
(36, 2, 901567890, 2),
(36, 3, 901567890, 1),
(37, 1, 900678901, 3),
(37, 2, 900678901, 1),
(38, 1, 901012345, 1),
(39, 3, 901901234, 2),
(40, 3, 900890123, 1),
(41, 1, 902012345, 1),
(41, 2, 902012345, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `infopedido`
--

CREATE TABLE `infopedido` (
  `IDPRODUCTO` int(11) NOT NULL,
  `NIT` int(11) NOT NULL,
  `IDPEDIDO` int(11) NOT NULL,
  `CANTIDAD` int(11) NOT NULL,
  `VALORUNITARIO` float NOT NULL,
  `SUBTOTAL` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `infopedido`
--

INSERT INTO `infopedido` (`IDPRODUCTO`, `NIT`, `IDPEDIDO`, `CANTIDAD`, `VALORUNITARIO`, `SUBTOTAL`) VALUES
(1, 900123456, 1, 1, 5000, 5000),
(1, 900234567, 16, 1, 20000, 20000),
(1, 900345678, 2, 1, 8000, 8000),
(1, 900678901, 10, 1, 5500, 5500),
(1, 900678901, 18, 3, 5500, 16500),
(1, 900890123, 13, 1, 3500, 3500),
(1, 900901234, 3, 1, 7500, 7500),
(1, 901012345, 8, 1, 8500, 8500),
(1, 901012345, 19, 1, 8500, 8500),
(1, 901123456, 6, 1, 5200, 5200),
(1, 901678901, 5, 1, 4800, 4800),
(1, 901890123, 10, 1, 6800, 6800),
(1, 902012345, 20, 1, 5500, 5500),
(2, 900123456, 11, 2, 10000, 20000),
(2, 900234567, 12, 1, 45000, 45000),
(2, 900345678, 7, 1, 9500, 9500),
(2, 900456789, 1, 1, 12000, 12000),
(2, 900567890, 4, 2, 4000, 8000),
(2, 900678901, 18, 1, 6500, 6500),
(2, 900901234, 5, 1, 4600, 4600),
(2, 900901234, 7, 1, 4600, 4600),
(2, 901456789, 9, 1, 2800, 2800),
(2, 901567890, 17, 2, 3500, 7000),
(2, 901789012, 9, 2, 2000, 4000),
(2, 901901234, 13, 2, 4600, 9200),
(2, 902012345, 10, 1, 4200, 4200),
(2, 902012345, 20, 2, 4200, 8400),
(3, 900234567, 16, 1, 55000, 55000),
(3, 900567890, 9, 2, 4900, 9800),
(3, 900678901, 4, 1, 8400, 8400),
(3, 900678901, 15, 1, 8400, 8400),
(3, 900789012, 2, 1, 4900, 4900),
(3, 900789012, 11, 1, 4900, 4900),
(3, 900890123, 3, 2, 4100, 8200),
(3, 900890123, 14, 2, 4100, 8200),
(3, 900890123, 20, 1, 4100, 4100),
(3, 901234567, 6, 1, 5600, 5600),
(3, 901345678, 14, 1, 4300, 4300),
(3, 901567890, 17, 1, 5200, 5200),
(3, 901678901, 12, 1, 7500, 7500),
(3, 901901234, 19, 2, 7800, 15600),
(4, 900123456, 15, 1, 3800, 3800),
(4, 900456789, 8, 2, 5200, 10400),
(4, 900789012, 4, 1, 2000, 2000),
(4, 900789012, 10, 1, 2000, 2000);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_direcciones_uduarios_pedidos`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_direcciones_uduarios_pedidos` (
`CEDULA` int(11)
,`barrio` varchar(30)
,`ciudad` varchar(30)
,`departamento` varchar(30)
,`descripcion` varchar(30)
,`cantidad` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_eficiencia`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_eficiencia` (
`NOMBRE` varchar(30)
,`PROMEDIO_DESPACHO` decimal(10,4)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_por_ciudad`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_por_ciudad` (
`CIUDAD` varchar(30)
,`CANTIDAD_PEDIDOS` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_por_productos`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_por_productos` (
`idProducto` int(11)
,`descripcion` varchar(30)
,`veces_vendido` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_por_tienda_ventas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_por_tienda_ventas` (
`NIT` int(11)
,`NOMBRE` varchar(30)
,`veces_vendido` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_tienda_por_empleado`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_tienda_por_empleado` (
`nombreTienda` varchar(30)
,`nombreEmpleado` varchar(30)
,`NDESPACHOS` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_ventas_fechas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_ventas_fechas` (
`FECHA` date
,`CANTIDAD_VENTAS` bigint(21)
,`TOTAL` double
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `informe_ventas_tienda`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `informe_ventas_tienda` (
`NIT` int(11)
,`TIENDA_NOMBRE` varchar(30)
,`CEDULA` int(11)
,`USUARIO_NOMBRE` varchar(30)
,`TOTAL` double
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `IDPEDIDO` int(11) NOT NULL,
  `FECHA` date NOT NULL,
  `TOTALPEDIDO` float NOT NULL,
  `CEDULA` int(11) NOT NULL,
  `IDDIRECCION` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`IDPEDIDO`, `FECHA`, `TOTALPEDIDO`, `CEDULA`, `IDDIRECCION`) VALUES
(1, '2025-06-15', 17000, 1012345678, 1),
(2, '2025-06-16', 12900, 1023456789, 22),
(3, '2025-06-20', 15700, 1034567890, 3),
(4, '2025-06-22', 18400, 1045678901, 24),
(5, '2025-06-25', 9400, 1056789012, 5),
(6, '2025-06-26', 10800, 1067890123, 16),
(7, '2025-06-27', 14100, 1078901234, 7),
(8, '2025-06-28', 18900, 1089012345, 8),
(9, '2025-06-29', 16600, 1090123456, 9),
(10, '2025-06-30', 18500, 1101234567, 19),
(11, '2025-07-01', 24900, 1112345678, 11),
(12, '2025-07-02', 52500, 1123456789, 12),
(13, '2025-07-03', 12700, 1134567890, 13),
(14, '2025-07-04', 12500, 1145678901, 14),
(15, '2025-07-05', 12200, 1156789012, 15),
(16, '2025-07-01', 75000, 1012345678, 1),
(17, '2025-07-02', 12200, 1023456789, 2),
(18, '2025-07-03', 23000, 1034567890, 3),
(19, '2025-07-04', 24100, 1045678901, 4),
(20, '2025-07-05', 18000, 1056789012, 5);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `pedidos_conmas_deun_producto`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `pedidos_conmas_deun_producto` (
`IDPEDIDO` int(11)
,`USUARIO` varchar(30)
,`PRODUCTOS_DIFERENTES` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `pedidos_sin_despachar`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `pedidos_sin_despachar` (
`IDDESPACHO` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `pedidos_usuario`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `pedidos_usuario` (
`NOMBRE` varchar(30)
,`COUNT(pedido.CEDULA)` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `IDPRODUCTO` int(11) NOT NULL,
  `NIT` int(11) NOT NULL,
  `DESCRIPCION` varchar(30) NOT NULL,
  `LINEAPRODUCTO` varchar(30) NOT NULL,
  `PESO` float NOT NULL,
  `DETALLES` varchar(30) NOT NULL,
  `PRECIO` float NOT NULL,
  `TIEMPOGARANTIA` int(11) NOT NULL,
  `COSTOCOMPRA` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`IDPRODUCTO`, `NIT`, `DESCRIPCION`, `LINEAPRODUCTO`, `PESO`, `DETALLES`, `PRECIO`, `TIEMPOGARANTIA`, `COSTOCOMPRA`) VALUES
(1, 900123456, 'Arroz Premium 1Kg', 'Alimentos', 1, 'Empaque sellado, grano largo', 5000, 12, 3500),
(1, 900234567, 'Camiseta Casual', 'Ropa', 0.2, 'Algodón 100%', 20000, 6, 12000),
(1, 900345678, 'Café Molido 250g', 'Bebidas', 0.25, 'Empaque al vacío', 8000, 10, 5600),
(1, 900456789, 'Papel Higiénico x4', 'Aseo', 0.4, 'Paquete de 4 rollos', 7800, 24, 5200),
(1, 900567890, 'Shampoo 400ml', 'Higiene', 0.4, 'Botella plástica', 9500, 18, 6800),
(1, 900678901, 'Pan Tajado 500g', 'Alimentos', 0.5, 'Bolsa plástica', 5500, 4, 3800),
(1, 900789012, 'Cereal Integral 300g', 'Alimentos', 0.3, 'Caja cartón', 7800, 6, 5500),
(1, 900890123, 'Pasta Spaghetti 500g', 'Alimentos', 0.5, 'Empaque plástico', 3500, 12, 2300),
(1, 900901234, 'Suavizante 800ml', 'Aseo', 0.8, 'Botella plástica', 7500, 9, 5200),
(1, 901012345, 'Queso Campesino 250g', 'Lácteos', 0.25, 'Empaque sellado', 8500, 5, 6100),
(1, 901123456, 'Leche Entera 1L', 'Lácteos', 1, 'Caja tetrapak', 5200, 4, 3700),
(1, 901234567, 'Agua Mineral 600ml', 'Bebidas', 0.6, 'Botella plástica', 2500, 12, 1500),
(1, 901345678, 'Harina de Trigo 1Kg', 'Alimentos', 1, 'Bolsa plástica', 4200, 12, 2900),
(1, 901456789, 'Salsa de Tomate 200g', 'Alimentos', 0.2, 'Sachet plástico', 1500, 4, 900),
(1, 901567890, 'Desinfectante 500ml', 'Aseo', 0.5, 'Botella plástica', 5600, 12, 3900),
(1, 901678901, 'Té Verde 25 bolsas', 'Bebidas', 0.1, 'Caja cartón', 4800, 12, 3200),
(1, 901789012, 'Arequipe 250g', 'Dulces', 0.25, 'Envase plástico', 4900, 4, 3300),
(1, 901890123, 'Atún en lata 170g', 'Alimentos', 0.17, 'Lata metálica', 6800, 18, 4900),
(1, 901901234, 'Helado Vainilla 1L', 'Lácteos', 1, 'Envase plástico', 9500, 4, 7000),
(1, 902012345, 'Espagueti Integral 500g', 'Alimentos', 0.5, 'Bolsa plástica', 5500, 8, 3700),
(2, 900123456, 'Aceite de Girasol 1L', 'Alimentos', 0.9, 'Botella plástica', 10000, 6, 7500),
(2, 900234567, 'Jean Clásico', 'Ropa', 0.6, 'Denim azul', 45000, 12, 30000),
(2, 900345678, 'Chocolate en Polvo 500g', 'Bebidas', 0.5, 'Bolsa hermética', 9500, 12, 7000),
(2, 900456789, 'Detergente Líquido 1L', 'Aseo', 1, 'Botella plástica', 12000, 12, 8600),
(2, 900567890, 'Jabón de manos 250ml', 'Higiene', 0.25, 'Dispensador plástico', 4000, 6, 2700),
(2, 900678901, 'Mantequilla 250g', 'Alimentos', 0.25, 'Envase plástico', 6500, 3, 4600),
(2, 900789012, 'Galletas Dulces 150g', 'Alimentos', 0.15, 'Empaque individual', 3000, 4, 2200),
(2, 900890123, 'Lentejas 500g', 'Alimentos', 0.5, 'Bolsa plástica', 4000, 10, 2800),
(2, 900901234, 'Limpiavidrios 500ml', 'Aseo', 0.5, 'Botella rociadora', 4600, 6, 3000),
(2, 901012345, 'Yogurt Fresa 1L', 'Lácteos', 1, 'Botella plástica', 7000, 4, 4800),
(2, 901123456, 'Crema de Leche 200ml', 'Lácteos', 0.2, 'Envase plástico', 3400, 3, 2500),
(2, 901234567, 'Gaseosa Cola 2L', 'Bebidas', 2, 'Botella plástica', 5500, 12, 3800),
(2, 901345678, 'Maíz Pira 500g', 'Alimentos', 0.5, 'Bolsa sellada', 3800, 6, 2500),
(2, 901456789, 'Vinagre Blanco 500ml', 'Alimentos', 0.5, 'Botella plástica', 2800, 12, 1700),
(2, 901567890, 'Lavaloza Líquido 400ml', 'Aseo', 0.4, 'Botella plástica', 3500, 9, 2400),
(2, 901678901, 'Café Instantáneo 50g', 'Bebidas', 0.05, 'Frasco vidrio', 4300, 6, 2900),
(2, 901789012, 'Gomitas Surtidas 100g', 'Dulces', 0.1, 'Bolsa plástica', 2000, 3, 1300),
(2, 901890123, 'Sardinas en lata 125g', 'Alimentos', 0.125, 'Lata metálica', 4800, 12, 3400),
(2, 901901234, 'Mantequilla Light 200g', 'Lácteos', 0.2, 'Envase plástico', 4600, 3, 3200),
(2, 902012345, 'Arveja Verde 500g', 'Alimentos', 0.5, 'Bolsa plástica', 4200, 12, 2800),
(3, 900123456, 'Fríjol Bola Roja 500g', 'Alimentos', 0.5, 'Bolsa sellada', 4500, 8, 3000),
(3, 900234567, 'Chaqueta Liviana', 'Ropa', 0.8, 'Impermeable', 55000, 12, 36000),
(3, 900345678, 'Té Negro 25 bolsas', 'Bebidas', 0.1, 'Caja cartón', 4800, 12, 3200),
(3, 900456789, 'Gel de Baño 500ml', 'Higiene', 0.5, 'Botella plástica', 6800, 9, 4700),
(3, 900567890, 'Desodorante Roll-On 50ml', 'Higiene', 0.05, 'Envase plástico', 4900, 12, 3300),
(3, 900678901, 'Queso Mozzarella 200g', 'Lácteos', 0.2, 'Empaque sellado', 8400, 3, 6100),
(3, 900789012, 'Arequipe 250g', 'Dulces', 0.25, 'Envase plástico', 4900, 4, 3300),
(3, 900890123, 'Frijol Bola Roja 500g', 'Alimentos', 0.5, 'Bolsa plástica', 4100, 8, 2900),
(3, 900901234, 'Detergente Polvo 500g', 'Aseo', 0.5, 'Bolsa plástica', 6800, 9, 4700),
(3, 901012345, 'Jugo Piña 1L', 'Bebidas', 1, 'Botella plástica', 4900, 4, 3500),
(3, 901123456, 'Queso Doble Crema 300g', 'Lácteos', 0.3, 'Empaque sellado', 7800, 4, 5600),
(3, 901234567, 'Jugo de Naranja 1L', 'Bebidas', 1, 'Botella plástica', 5600, 8, 4000),
(3, 901345678, 'Natilla Tradicional 400g', 'Alimentos', 0.4, 'Bolsa plástica', 4300, 3, 3100),
(3, 901456789, 'Salsa Mayonesa 250g', 'Alimentos', 0.25, 'Envase plástico', 3200, 6, 2200),
(3, 901567890, 'Limpiador Multiusos 1L', 'Aseo', 1, 'Botella plástica', 5200, 6, 3500),
(3, 901678901, 'Milo 400g', 'Bebidas', 0.4, 'Empaque hermético', 7500, 12, 5200),
(3, 901789012, 'Chocolatina 50g', 'Dulces', 0.05, 'Empaque plástico', 2200, 3, 1500),
(3, 901890123, 'Frijol Bola Roja 500g', 'Alimentos', 0.5, 'Bolsa plástica', 4100, 8, 2900),
(3, 901901234, 'Queso Doble Crema 300g', 'Lácteos', 0.3, 'Empaque sellado', 7800, 4, 5600),
(3, 902012345, 'Avena en Hojuelas 500g', 'Alimentos', 0.5, 'Bolsa plástica', 3600, 12, 2500),
(4, 900123456, 'Lenteja 500g', 'Alimentos', 0.5, 'Bolsa sellada', 3800, 8, 2500),
(4, 900234567, 'Sudadera Deportiva', 'Ropa', 0.5, 'Tela respirable', 39000, 6, 25000),
(4, 900456789, 'Limpiador Multiusos 1L', 'Aseo', 1, 'Botella plástica', 5200, 6, 3500),
(4, 900789012, 'Gomitas Surtidas 100g', 'Dulces', 0.1, 'Bolsa plástica', 2000, 3, 1300);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tienda`
--

CREATE TABLE `tienda` (
  `NIT` int(11) NOT NULL,
  `NOMBRE` varchar(30) NOT NULL,
  `DIRECCION` varchar(15) NOT NULL,
  `TELEFONO` varchar(15) NOT NULL,
  `CORREO` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tienda`
--

INSERT INTO `tienda` (`NIT`, `NOMBRE`, `DIRECCION`, `TELEFONO`, `CORREO`) VALUES
(900123456, 'Súper Alimentos Norte', 'Calle 10 # 15-2', '6011111111', 'norte@superalim'),
(900234567, 'Moda Urbana', 'Carrera 7 # 45-', '6012222222', 'contacto@modaur'),
(900345678, 'Electro Hogar', 'Calle 50 # 30-1', '6013333333', 'info@electrohog'),
(900456789, 'Mercado Popular', 'Avenida 68 # 20', '6014444444', 'ventas@mercadop'),
(900567890, 'Tecnología Plus', 'Calle 72 # 12-3', '6015555555', 'contacto@tecnol'),
(900678901, 'Ropa y Estilo', 'Carrera 30 # 60', '6016666666', 'moda@ropayestil'),
(900789012, 'La Bodega Central', 'Diagonal 40 # 2', '6017777777', 'info@bodegacent'),
(900890123, 'Ferretería Siglo XXI', 'Calle 65 # 13-5', '6018888888', 'ventas@ferreter'),
(900901234, 'Papelería Creativa', 'Carrera 15 # 80', '6019999999', 'contacto@papele'),
(901012345, 'Tienda Naturista Vida', 'Transversal 17 ', '6011010101', 'salud@naturista'),
(901123456, 'Juguetería Fantasía', 'Calle 20 # 19-4', '6011212121', 'ventas@jugueter'),
(901234567, 'Supermercado Sur', 'Carrera 50 # 70', '6011313131', 'contacto@superm'),
(901345678, 'Librería Letras', 'Calle 32 # 16-2', '6011414141', 'ventas@libreria'),
(901456789, 'Calzado Moderno', 'Avenida 1 # 12-', '6011515151', 'contacto@calzad'),
(901567890, 'Perfumería Elegance', 'Carrera 18 # 52', '6011616161', 'info@perfumeria'),
(901678901, 'Mascotas Felices', 'Calle 12 # 22-4', '6011717171', 'contacto@mascot'),
(901789012, 'Deportes Total', 'Carrera 22 # 58', '6011818181', 'info@deportesto'),
(901890123, 'Accesorios Belleza', 'Calle 45 # 10-3', '6011920192', 'ventas@accesori'),
(901901234, 'Hogar & Decoración', 'Carrera 24 # 72', '6012020202', 'contacto@hogary'),
(902012345, 'Café Gourmet', 'Calle 55 # 33-2', '6012121212', 'info@cafegourme');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `CEDULA` int(11) NOT NULL,
  `NOMBRE` varchar(30) NOT NULL,
  `TELEFONOFIJO` varchar(30) DEFAULT NULL,
  `CELULAR` varchar(30) NOT NULL,
  `CORREOPRINCIPAL` varchar(30) NOT NULL,
  `CORREOSECUNDARIO` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`CEDULA`, `NOMBRE`, `TELEFONOFIJO`, `CELULAR`, `CORREOPRINCIPAL`, `CORREOSECUNDARIO`) VALUES
(1012345678, 'Ana Pérez', '6011234567', '3001234567', 'ana.perez@email.com', 'ana.perez2@email.com'),
(1023456789, 'Juan López', '6012234567', '3002234567', 'juan.lopez@email.com', 'juan.lopez2@email.com'),
(1034567890, 'María Torres', '6013234567', '3003234567', 'maria.torres@email.com', 'maria.torres2@email.com'),
(1045678901, 'Pedro Gómez', '6014234567', '3004234567', 'pedro.gomez@email.com', 'pedro.gomez2@email.com'),
(1056789012, 'Laura Díaz', '6015234567', '3005234567', 'laura.diaz@email.com', 'laura.diaz2@email.com'),
(1067890123, 'Carlos Ruiz', '6016234567', '3006234567', 'carlos.ruiz@email.com', 'carlos.ruiz2@email.com'),
(1078901234, 'Sandra Mora', '6017234567', '3007234567', 'sandra.mora@email.com', 'sandra.mora2@email.com'),
(1089012345, 'Felipe Castro', '6018234567', '3008234567', 'felipe.castro@email.com', 'felipe.castro2@email.com'),
(1090123456, 'Diana Rojas', '6019234567', '3009234567', 'diana.rojas@email.com', 'diana.rojas2@email.com'),
(1101234567, 'Miguel Suárez', '6010245678', '3010245678', 'miguel.suarez@email.com', 'miguel.suarez2@email.com'),
(1112345678, 'Luisa Herrera', '6011245678', '3011245678', 'luisa.herrera@email.com', 'luisa.herrera2@email.com'),
(1123456789, 'David Vargas', '6012245678', '3012245678', 'david.vargas@email.com', 'david.vargas2@email.com'),
(1134567890, 'Mónica Ramírez', '6013245678', '3013245678', 'monica.ramirez@email.com', 'monica.ramirez2@email.com'),
(1145678901, 'José Castro', '6014245678', '3014245678', 'jose.castro@email.com', 'jose.castro2@email.com'),
(1156789012, 'Patricia León', '6015245678', '3015245678', 'patricia.leon@email.com', 'patricia.leon2@email.com'),
(1167890123, 'Andrés Beltrán', '6016245678', '3016245678', 'andres.beltran@email.com', 'andres.beltran2@email.com'),
(1178901234, 'Paula Niño', '6017245678', '3017245678', 'paula.nino@email.com', 'paula.nino2@email.com'),
(1189012345, 'Ricardo Peña', '6018245678', '3018245678', 'ricardo.pena@email.com', 'ricardo.pena2@email.com'),
(1190123456, 'Natalia Vega', '6019245678', '3019245678', 'natalia.vega@email.com', 'natalia.vega2@email.com'),
(1201234567, 'Jorge Ayala', '6010345678', '3010345678', 'jorge.ayala@email.com', 'jorge.ayala2@email.com');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `usuarios_quehan_comprado_enmas_tiendas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `usuarios_quehan_comprado_enmas_tiendas` (
`CEDULA` int(11)
,`NOMBRE` varchar(30)
,`TIENDAS_DIFERENTES` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `ventas_periodotiempo`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `ventas_periodotiempo` (
`FECHA` date
,`TOTAL_PEDIDOS` bigint(21)
,`TOTAL_VENTAS` double
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `ventas_tiendas_8000`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `ventas_tiendas_8000` (
`NIT` int(11)
,`NOMBRE` varchar(30)
,`PROMEDIO_VENTA` double
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_despacho`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_despacho` (
`IDDESPACHO` int(11)
,`DESCRIPCION` varchar(30)
,`CANTIDAD` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_pedido`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_pedido` (
`idPedido` int(11)
,`idProducto` int(11)
,`descripcion` varchar(30)
,`cantidad` int(11)
,`valorUnitario` float
,`subTotal` float
);

-- --------------------------------------------------------

--
-- Estructura para la vista `compra_productos_tienda`
--
DROP TABLE IF EXISTS `compra_productos_tienda`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `compra_productos_tienda`  AS SELECT `tienda`.`NIT` AS `NIT`, `tienda`.`NOMBRE` AS `NOMBRE`, avg(`producto`.`COSTOCOMPRA`) AS `PROMEDIOCOMPRA` FROM ((`tienda` join `infopedido`) join `producto`) WHERE `tienda`.`NIT` = `infopedido`.`NIT` AND `infopedido`.`IDPRODUCTO` = `producto`.`IDPRODUCTO` GROUP BY `tienda`.`NIT`, `tienda`.`NOMBRE` ORDER BY `tienda`.`NIT` DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `despachos_periodotiempo`
--
DROP TABLE IF EXISTS `despachos_periodotiempo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `despachos_periodotiempo`  AS SELECT `tienda`.`NOMBRE` AS `TIENDA`, `despacho`.`FECHA` AS `FECHA`, count(0) AS `TOTAL_DESPACHOS` FROM (`despacho` join `tienda` on(`despacho`.`NIT` = `tienda`.`NIT`)) WHERE `despacho`.`FECHA` between '2025-07-01' and '2025-07-07' GROUP BY `tienda`.`NOMBRE`, `despacho`.`FECHA` ORDER BY `tienda`.`NOMBRE` ASC, `despacho`.`FECHA` ASC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `dinero_gastado_por_usuario`
--
DROP TABLE IF EXISTS `dinero_gastado_por_usuario`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `dinero_gastado_por_usuario`  AS SELECT `usuario`.`NOMBRE` AS `NOMBRE`, sum(`pedido`.`TOTALPEDIDO`) AS `TotalGastado` FROM (`usuario` join `pedido`) WHERE `usuario`.`CEDULA` = `pedido`.`CEDULA` GROUP BY `usuario`.`CEDULA` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `dinero_recaudado_tiendas`
--
DROP TABLE IF EXISTS `dinero_recaudado_tiendas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `dinero_recaudado_tiendas`  AS SELECT `tienda`.`NOMBRE` AS `TIENDA`, `tienda`.`NIT` AS `NIT`, sum(`infopedido`.`SUBTOTAL`) AS `TOTAL_RECAUDADO` FROM ((`tienda` join `producto` on(`tienda`.`NIT` = `producto`.`NIT`)) join `infopedido` on(`producto`.`IDPRODUCTO` = `infopedido`.`IDPRODUCTO` and `producto`.`NIT` = `infopedido`.`NIT`)) GROUP BY `tienda`.`NOMBRE`, `tienda`.`NIT` ORDER BY sum(`infopedido`.`SUBTOTAL`) DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `empleados_despachos`
--
DROP TABLE IF EXISTS `empleados_despachos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `empleados_despachos`  AS SELECT `despacho`.`IDDESPACHO` AS `IDDESPACHO`, `empleado`.`NOMBRE` AS `NOMBRE_EMPLEADO`, `tienda`.`NOMBRE` AS `NOMBRE_TIENDADESPACHADA` FROM ((`despacho` join `empleado`) join `tienda`) WHERE `despacho`.`NIT` = `tienda`.`NIT` AND `despacho`.`IDEMPLEADO` = `empleado`.`IDEMPLEADO` GROUP BY `despacho`.`IDDESPACHO` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_direcciones_uduarios_pedidos`
--
DROP TABLE IF EXISTS `informe_direcciones_uduarios_pedidos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_direcciones_uduarios_pedidos`  AS SELECT `usuario`.`CEDULA` AS `CEDULA`, `direccion_usuario`.`BARRIO` AS `barrio`, `direccion_usuario`.`CIUDAD` AS `ciudad`, `direccion_usuario`.`DEPARTAMENTO` AS `departamento`, `producto`.`DESCRIPCION` AS `descripcion`, `infopedido`.`CANTIDAD` AS `cantidad` FROM ((((`pedido` join `usuario`) join `direccion_usuario`) join `infopedido`) join `producto`) WHERE `pedido`.`CEDULA` = `usuario`.`CEDULA` AND `usuario`.`CEDULA` = `direccion_usuario`.`CEDULA` AND `pedido`.`IDPEDIDO` = `infopedido`.`IDPEDIDO` AND `infopedido`.`IDPRODUCTO` = `producto`.`IDPRODUCTO` GROUP BY `usuario`.`CEDULA` ORDER BY `infopedido`.`CANTIDAD` DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_eficiencia`
--
DROP TABLE IF EXISTS `informe_eficiencia`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_eficiencia`  AS SELECT `tienda`.`NOMBRE` AS `NOMBRE`, avg(to_days(`despacho`.`FECHA`) - to_days(`pedido`.`FECHA`)) AS `PROMEDIO_DESPACHO` FROM ((`despacho` join `tienda`) join `pedido`) WHERE `despacho`.`NIT` = `tienda`.`NIT` AND `despacho`.`IDPEDIDO` = `pedido`.`IDPEDIDO` GROUP BY `tienda`.`NIT` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_por_ciudad`
--
DROP TABLE IF EXISTS `informe_por_ciudad`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_por_ciudad`  AS SELECT `direccion_usuario`.`CIUDAD` AS `CIUDAD`, count(`pedido`.`IDPEDIDO`) AS `CANTIDAD_PEDIDOS` FROM (`pedido` join `direccion_usuario`) WHERE `pedido`.`IDDIRECCION` = `direccion_usuario`.`IDDIRECCION` GROUP BY `direccion_usuario`.`CIUDAD` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_por_productos`
--
DROP TABLE IF EXISTS `informe_por_productos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_por_productos`  AS SELECT `producto`.`IDPRODUCTO` AS `idProducto`, `producto`.`DESCRIPCION` AS `descripcion`, count(`infopedido`.`CANTIDAD`) AS `veces_vendido` FROM (`infopedido` join `producto`) WHERE `infopedido`.`IDPRODUCTO` = `producto`.`IDPRODUCTO` AND `infopedido`.`NIT` = `producto`.`NIT` GROUP BY `producto`.`IDPRODUCTO`, `producto`.`DESCRIPCION` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_por_tienda_ventas`
--
DROP TABLE IF EXISTS `informe_por_tienda_ventas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_por_tienda_ventas`  AS SELECT `tienda`.`NIT` AS `NIT`, `tienda`.`NOMBRE` AS `NOMBRE`, count(`infopedido`.`CANTIDAD`) AS `veces_vendido` FROM (`infopedido` join `tienda`) WHERE `infopedido`.`NIT` = `tienda`.`NIT` GROUP BY `tienda`.`NIT`, `tienda`.`NOMBRE` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_tienda_por_empleado`
--
DROP TABLE IF EXISTS `informe_tienda_por_empleado`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_tienda_por_empleado`  AS SELECT `tienda`.`NOMBRE` AS `nombreTienda`, `empleado`.`NOMBRE` AS `nombreEmpleado`, count(`despacho`.`IDEMPLEADO`) AS `NDESPACHOS` FROM ((`tienda` join `empleado`) join `despacho`) WHERE `tienda`.`NIT` = `empleado`.`NIT` AND `despacho`.`IDEMPLEADO` = `empleado`.`IDEMPLEADO` GROUP BY `tienda`.`NOMBRE`, `empleado`.`NOMBRE` ORDER BY count(`despacho`.`IDEMPLEADO`) DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_ventas_fechas`
--
DROP TABLE IF EXISTS `informe_ventas_fechas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_ventas_fechas`  AS SELECT `pedido`.`FECHA` AS `FECHA`, count(`pedido`.`IDPEDIDO`) AS `CANTIDAD_VENTAS`, sum(`pedido`.`TOTALPEDIDO`) AS `TOTAL` FROM `pedido` GROUP BY `pedido`.`FECHA` ORDER BY sum(`pedido`.`TOTALPEDIDO`) DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `informe_ventas_tienda`
--
DROP TABLE IF EXISTS `informe_ventas_tienda`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `informe_ventas_tienda`  AS SELECT `tienda`.`NIT` AS `NIT`, `tienda`.`NOMBRE` AS `TIENDA_NOMBRE`, `usuario`.`CEDULA` AS `CEDULA`, `usuario`.`NOMBRE` AS `USUARIO_NOMBRE`, sum(`pedido`.`TOTALPEDIDO`) AS `TOTAL` FROM (((`usuario` join `pedido`) join `tienda`) join `infopedido`) WHERE `usuario`.`CEDULA` = `pedido`.`CEDULA` AND `infopedido`.`IDPEDIDO` = `pedido`.`IDPEDIDO` AND `infopedido`.`NIT` = `tienda`.`NIT` GROUP BY `tienda`.`NIT`, `tienda`.`NOMBRE`, `usuario`.`CEDULA`, `usuario`.`NOMBRE` ORDER BY sum(`pedido`.`TOTALPEDIDO`) DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `pedidos_conmas_deun_producto`
--
DROP TABLE IF EXISTS `pedidos_conmas_deun_producto`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `pedidos_conmas_deun_producto`  AS SELECT `pedido`.`IDPEDIDO` AS `IDPEDIDO`, `usuario`.`NOMBRE` AS `USUARIO`, count(distinct `infopedido`.`IDPRODUCTO`) AS `PRODUCTOS_DIFERENTES` FROM ((`pedido` join `usuario` on(`pedido`.`CEDULA` = `usuario`.`CEDULA`)) join `infopedido` on(`pedido`.`IDPEDIDO` = `infopedido`.`IDPEDIDO`)) GROUP BY `pedido`.`IDPEDIDO`, `usuario`.`NOMBRE` HAVING count(distinct `infopedido`.`IDPRODUCTO`) > 1 ORDER BY count(distinct `infopedido`.`IDPRODUCTO`) DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `pedidos_sin_despachar`
--
DROP TABLE IF EXISTS `pedidos_sin_despachar`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `pedidos_sin_despachar`  AS SELECT `despacho`.`IDDESPACHO` AS `IDDESPACHO` FROM `despacho` WHERE `despacho`.`FECHA` = NULL ;

-- --------------------------------------------------------

--
-- Estructura para la vista `pedidos_usuario`
--
DROP TABLE IF EXISTS `pedidos_usuario`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `pedidos_usuario`  AS SELECT `usuario`.`NOMBRE` AS `NOMBRE`, count(`pedido`.`CEDULA`) AS `COUNT(pedido.CEDULA)` FROM (`usuario` join `pedido`) WHERE `usuario`.`CEDULA` = `pedido`.`CEDULA` GROUP BY `usuario`.`CEDULA` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `usuarios_quehan_comprado_enmas_tiendas`
--
DROP TABLE IF EXISTS `usuarios_quehan_comprado_enmas_tiendas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `usuarios_quehan_comprado_enmas_tiendas`  AS SELECT `usuario`.`CEDULA` AS `CEDULA`, `usuario`.`NOMBRE` AS `NOMBRE`, count(distinct `infopedido`.`NIT`) AS `TIENDAS_DIFERENTES` FROM ((`usuario` join `pedido` on(`usuario`.`CEDULA` = `pedido`.`CEDULA`)) join `infopedido` on(`pedido`.`IDPEDIDO` = `infopedido`.`IDPEDIDO`)) GROUP BY `usuario`.`CEDULA`, `usuario`.`NOMBRE` ORDER BY count(distinct `infopedido`.`NIT`) DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `ventas_periodotiempo`
--
DROP TABLE IF EXISTS `ventas_periodotiempo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ventas_periodotiempo`  AS SELECT `pedido`.`FECHA` AS `FECHA`, count(0) AS `TOTAL_PEDIDOS`, sum(`pedido`.`TOTALPEDIDO`) AS `TOTAL_VENTAS` FROM `pedido` GROUP BY `pedido`.`FECHA` ORDER BY `pedido`.`FECHA` ASC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `ventas_tiendas_8000`
--
DROP TABLE IF EXISTS `ventas_tiendas_8000`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ventas_tiendas_8000`  AS SELECT `tienda`.`NIT` AS `NIT`, `tienda`.`NOMBRE` AS `NOMBRE`, avg(`infopedido`.`SUBTOTAL`) AS `PROMEDIO_VENTA` FROM (`tienda` join `infopedido`) WHERE `tienda`.`NIT` = `infopedido`.`NIT` GROUP BY `tienda`.`NIT`, `tienda`.`NOMBRE` HAVING avg(`infopedido`.`SUBTOTAL`) > 8000 ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_despacho`
--
DROP TABLE IF EXISTS `vista_productos_despacho`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_despacho`  AS SELECT `infodespacho`.`IDDESPACHO` AS `IDDESPACHO`, `producto`.`DESCRIPCION` AS `DESCRIPCION`, `infodespacho`.`CANTIDAD` AS `CANTIDAD` FROM (`infodespacho` join `producto`) WHERE `infodespacho`.`IDPRODUCTO` = `producto`.`IDPRODUCTO` AND `producto`.`NIT` = `infodespacho`.`NIT` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_pedido`
--
DROP TABLE IF EXISTS `vista_productos_pedido`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_pedido`  AS SELECT `ip`.`IDPEDIDO` AS `idPedido`, `ip`.`IDPRODUCTO` AS `idProducto`, `p`.`DESCRIPCION` AS `descripcion`, `ip`.`CANTIDAD` AS `cantidad`, `ip`.`VALORUNITARIO` AS `valorUnitario`, `ip`.`SUBTOTAL` AS `subTotal` FROM (`infopedido` `ip` join `producto` `p`) WHERE `ip`.`IDPRODUCTO` = `p`.`IDPRODUCTO` AND `ip`.`NIT` = `p`.`NIT` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `despacho`
--
ALTER TABLE `despacho`
  ADD PRIMARY KEY (`IDDESPACHO`),
  ADD KEY `IDEMPLEADO` (`IDEMPLEADO`),
  ADD KEY `IDPEDIDO` (`IDPEDIDO`);

--
-- Indices de la tabla `direccion_usuario`
--
ALTER TABLE `direccion_usuario`
  ADD PRIMARY KEY (`IDDIRECCION`),
  ADD KEY `CEDULA` (`CEDULA`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`IDEMPLEADO`),
  ADD KEY `NIT` (`NIT`);

--
-- Indices de la tabla `infodespacho`
--
ALTER TABLE `infodespacho`
  ADD PRIMARY KEY (`IDDESPACHO`,`IDPRODUCTO`,`NIT`),
  ADD KEY `IDPRODUCTO` (`IDPRODUCTO`),
  ADD KEY `NIT` (`NIT`);

--
-- Indices de la tabla `infopedido`
--
ALTER TABLE `infopedido`
  ADD PRIMARY KEY (`IDPRODUCTO`,`NIT`,`IDPEDIDO`),
  ADD KEY `NIT` (`NIT`),
  ADD KEY `IDPEDIDO` (`IDPEDIDO`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`IDPEDIDO`),
  ADD KEY `CEDULA` (`CEDULA`),
  ADD KEY `IDDIRECCION` (`IDDIRECCION`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`IDPRODUCTO`,`NIT`),
  ADD KEY `NIT` (`NIT`);

--
-- Indices de la tabla `tienda`
--
ALTER TABLE `tienda`
  ADD PRIMARY KEY (`NIT`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`CEDULA`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `despacho`
--
ALTER TABLE `despacho`
  ADD CONSTRAINT `despacho_ibfk_1` FOREIGN KEY (`IDEMPLEADO`) REFERENCES `empleado` (`IDEMPLEADO`),
  ADD CONSTRAINT `despacho_ibfk_2` FOREIGN KEY (`IDPEDIDO`) REFERENCES `pedido` (`IDPEDIDO`);

--
-- Filtros para la tabla `direccion_usuario`
--
ALTER TABLE `direccion_usuario`
  ADD CONSTRAINT `direccion_usuario_ibfk_1` FOREIGN KEY (`CEDULA`) REFERENCES `usuario` (`CEDULA`);

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`NIT`) REFERENCES `tienda` (`NIT`);

--
-- Filtros para la tabla `infodespacho`
--
ALTER TABLE `infodespacho`
  ADD CONSTRAINT `infodespacho_ibfk_1` FOREIGN KEY (`IDDESPACHO`) REFERENCES `despacho` (`IDDESPACHO`),
  ADD CONSTRAINT `infodespacho_ibfk_2` FOREIGN KEY (`IDPRODUCTO`) REFERENCES `producto` (`IDPRODUCTO`),
  ADD CONSTRAINT `infodespacho_ibfk_3` FOREIGN KEY (`NIT`) REFERENCES `producto` (`NIT`);

--
-- Filtros para la tabla `infopedido`
--
ALTER TABLE `infopedido`
  ADD CONSTRAINT `infopedido_ibfk_1` FOREIGN KEY (`IDPRODUCTO`) REFERENCES `producto` (`IDPRODUCTO`),
  ADD CONSTRAINT `infopedido_ibfk_2` FOREIGN KEY (`NIT`) REFERENCES `producto` (`NIT`),
  ADD CONSTRAINT `infopedido_ibfk_3` FOREIGN KEY (`IDPEDIDO`) REFERENCES `pedido` (`IDPEDIDO`);

--
-- Filtros para la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`CEDULA`) REFERENCES `usuario` (`CEDULA`),
  ADD CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`IDDIRECCION`) REFERENCES `direccion_usuario` (`IDDIRECCION`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`NIT`) REFERENCES `tienda` (`NIT`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
