-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 10-04-2024 a las 03:43:47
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
-- Base de datos: `bd_lemus`
--
CREATE DATABASE IF NOT EXISTS `bd_lemus` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bd_lemus`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_cabecera_venta`
--

CREATE TABLE `tb_cabecera_venta` (
  `idCabeceraVenta` int(11) NOT NULL,
  `idCliente` int(11) NOT NULL,
  `valorPagar` double(10,2) NOT NULL,
  `fechaVenta` date NOT NULL,
  `estado` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_cabecera_venta`
--

INSERT INTO `tb_cabecera_venta` (`idCabeceraVenta`, `idCliente`, `valorPagar`, `fechaVenta`, `estado`) VALUES
(1, 1, 12.42, '2024-04-04', 1),
(2, 23, 76.82, '2024-04-09', 1),
(3, 2, 27.66, '2024-04-09', 1),
(4, 26, 67.73, '2024-04-09', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_categoria`
--

CREATE TABLE `tb_categoria` (
  `idCategoria` int(11) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `estado` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_categoria`
--

INSERT INTO `tb_categoria` (`idCategoria`, `descripcion`, `estado`) VALUES
(1, 'H. manuales', 1),
(2, 'H. eléctricas', 1),
(3, 'General', 1),
(4, 'Pinturas y acabados', 1),
(5, 'Construcción', 1),
(6, 'Plomería', 1),
(7, 'Electricidad', 1),
(8, 'Jardinería', 1),
(9, 'Cerrajería', 1),
(10, 'Seguridad y protección', 1),
(11, 'Iluminación', 1),
(12, 'Decoración', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_cliente`
--

CREATE TABLE `tb_cliente` (
  `idCliente` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `apellido` varchar(30) NOT NULL,
  `cedula` varchar(15) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `direccion` varchar(100) NOT NULL,
  `estado` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_cliente`
--

INSERT INTO `tb_cliente` (`idCliente`, `nombre`, `apellido`, `cedula`, `telefono`, `direccion`, `estado`) VALUES
(1, 'Adolf', 'Hitler', '111111111', '1111111', 'Colonia Escalón, San Salvador, San Salvador', 1),
(2, 'Winston', 'Churchill', '222222222', '2222222', 'Colonia Flor Blanca, San Salvador, San Salvador', 1),
(3, 'Franklin', 'Roosevelt', '333333333', '3333333', 'Colonia Médica, San Salvador, San Salvador', 1),
(4, 'Joseph', 'Stalin', '444444444', '4444444', 'Colonia San Benito, San Salvador, San Salvador', 1),
(5, 'Mao', 'Zedong', '555555555', '5555555', 'Colonia Miramonte, San Salvador, San Salvador', 1),
(6, 'Nelson', 'Mandela', '666666666', '6666666', 'Colonia San Francisco, San Salvador, San Salvador', 1),
(7, 'Mahatma', 'Gandhi', '777777777', '7777777', 'Colonia Layco, San Salvador, San Salvador', 1),
(8, 'Fidel', 'Castro', '888888888', '8888888', 'Colonia Cucumacayan, San Salvador, San Salvador', 1),
(9, 'Wolfgang', 'Mozart', '999999999', '9999999', 'Colonia San Rafael, San Salvador, San Salvador', 1),
(10, 'Leonardo', 'Da Vinci', '1010101010', '10101010', 'Colonia Escalón, San Salvador, San Salvador', 1),
(11, 'Michelangelo', 'Buonarroti', '1111111111', '11111111', 'Colonia Flor Blanca, San Salvador, San Salvador', 1),
(12, 'Galileo', 'Galilei', '1212121212', '12121212', 'Colonia Médica, San Salvador, San Salvador', 1),
(13, 'Isaac', 'Newton', '1313131313', '13131313', 'Colonia San Benito, San Salvador, San Salvador', 1),
(14, 'Albert', 'Einstein', '1414141414', '14141414', 'Colonia Miramonte, San Salvador, San Salvador', 1),
(15, 'Charles', 'Darwin', '1515151515', '15151515', 'Colonia San Francisco, San Salvador, San Salvador', 1),
(16, 'Napoleón', 'Bonaparte', '1616161616', '16161616', 'Colonia Layco, San Salvador, San Salvador', 1),
(17, 'Benito', 'Mussolini', '1717171717', '17171717', 'Colonia Cucumacayan, San Salvador, San Salvador', 1),
(18, 'Mikhail', 'Gorbachev', '1818181818', '18181818', 'Colonia San Rafael, San Salvador, San Salvador', 1),
(19, 'Vladimir', 'Lenin', '1919191919', '19191919', 'Colonia Escalón, San Salvador, San Salvador', 1),
(20, 'Josef', 'Mengele', '2020202020', '20202020', 'Colonia Flor Blanca, San Salvador, San Salvador', 1),
(21, 'Wolfgang', 'Amadeus Mozart', '2121212121', '21212121', 'Colonia Médica, San Salvador, San Salvador', 1),
(22, 'Walt', 'Disney', '2222222222', '22222222', 'Colonia San Benito, San Salvador, San Salvador', 1),
(23, 'Oscar', 'Wilde', '2323232323', '23232323', 'Colonia Miramonte, San Salvador, San Salvador', 1),
(24, 'Simón', 'Bolívar', '2424242424', '24242424', 'Colonia San Francisco, San Salvador, San Salvador', 1),
(25, 'Miguel', 'Hidalgo', '2525252525', '25252525', 'Colonia Layco, San Salvador, San Salvador', 1),
(26, 'Max', 'Steven', '614262123', '61666377', 'Usulutan', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_detalle_venta`
--

CREATE TABLE `tb_detalle_venta` (
  `idDetalleVenta` int(11) NOT NULL,
  `idCabeceraVenta` int(11) NOT NULL,
  `idProducto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precioUnitario` double(10,2) NOT NULL,
  `subtotal` double(10,2) NOT NULL,
  `descuento` double(10,2) NOT NULL,
  `iva` double(10,2) NOT NULL,
  `totalPagar` double(10,2) NOT NULL,
  `estado` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_detalle_venta`
--

INSERT INTO `tb_detalle_venta` (`idDetalleVenta`, `idCabeceraVenta`, `idProducto`, `cantidad`, `precioUnitario`, `subtotal`, `descuento`, `iva`, `totalPagar`, `estado`) VALUES
(1, 1, 1, 1, 10.99, 10.99, 0.00, 1.43, 12.42, 1),
(2, 2, 4, 1, 7.99, 7.99, 0.00, 1.04, 9.03, 1),
(3, 2, 16, 1, 59.99, 59.99, 0.00, 7.80, 67.79, 1),
(4, 3, 3, 1, 8.49, 8.49, 0.00, 1.10, 9.59, 1),
(5, 3, 5, 1, 15.99, 15.99, 0.00, 2.08, 18.07, 1),
(6, 4, 1, 4, 10.99, 43.96, 0.00, 5.71, 49.67, 1),
(7, 4, 4, 2, 7.99, 15.98, 0.00, 2.08, 18.06, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_producto`
--

CREATE TABLE `tb_producto` (
  `idProducto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` double(10,2) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `porcentajeIva` int(2) NOT NULL,
  `idCategoria` int(11) NOT NULL,
  `estado` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_producto`
--

INSERT INTO `tb_producto` (`idProducto`, `nombre`, `cantidad`, `precio`, `descripcion`, `porcentajeIva`, `idCategoria`, `estado`) VALUES
(1, 'Martillo', 95, 10.99, 'Martillo de acero forjado', 13, 1, 1),
(2, 'Destornillador Phillips', 150, 5.99, 'Destornillador con punta Phillips', 13, 1, 1),
(3, 'Llave ajustable', 119, 8.49, 'Llave inglesa de ajuste rápido', 13, 1, 1),
(4, 'Alicate de corte', 87, 7.99, 'Alicate de corte diagonal', 13, 1, 1),
(5, 'Sierra manual', 79, 15.99, 'Sierra manual para madera', 13, 1, 1),
(6, 'Taladro manual', 70, 29.99, 'Taladro manual con brocas', 13, 1, 1),
(7, 'Cinta métrica', 200, 3.99, 'Cinta métrica de 3 metros', 13, 1, 1),
(8, 'Nivel de burbuja', 180, 6.49, 'Nivel de burbuja magnético', 13, 1, 1),
(9, 'Llave Allen', 160, 4.99, 'Juego de llaves Allen', 13, 1, 1),
(10, 'Cincel', 110, 9.99, 'Cincel de punta plana', 13, 1, 1),
(11, 'Tijeras de hojalatero', 100, 7.99, 'Tijeras para cortar láminas metálicas', 13, 1, 1),
(12, 'Cepillo de carpintero', 90, 12.99, 'Cepillo de carpintero de acero', 13, 1, 1),
(13, 'Punzón', 80, 2.99, 'Punzón de acero templado', 13, 1, 1),
(14, 'Lima', 70, 4.49, 'Juego de limas de diferentes tamaños', 13, 1, 1),
(15, 'Prensa de tornillo', 60, 19.99, 'Prensa de tornillo para trabajos de carpintería', 13, 1, 1),
(16, 'Taladro eléctrico', 49, 59.99, 'Taladro eléctrico con percusión', 13, 2, 1),
(17, 'Sierra circular', 40, 79.99, 'Sierra circular de 7.25 pulgadas', 13, 2, 1),
(18, 'Amoladora angular', 30, 49.99, 'Amoladora angular de 4.5 pulgadas', 13, 2, 1),
(19, 'Martillo demoledor', 20, 149.99, 'Martillo demoledor eléctrico de 1500W', 13, 2, 1),
(20, 'Taladro percutor', 60, 69.99, 'Taladro percutor de 800W', 13, 2, 1),
(21, 'Lijadora orbital', 35, 39.99, 'Lijadora orbital de 200W', 13, 2, 1),
(22, 'Pistola de calor', 25, 29.99, 'Pistola de calor de 2000W', 13, 2, 1),
(23, 'Sierra de calar', 45, 54.99, 'Sierra de calar de 500W', 13, 2, 1),
(24, 'Atornillador eléctrico', 55, 34.99, 'Atornillador eléctrico de batería', 13, 2, 1),
(25, 'Cepillo eléctrico', 40, 44.99, 'Cepillo eléctrico de 750W', 13, 2, 1),
(26, 'Cortadora de cerámica', 30, 69.99, 'Cortadora de cerámica de 1200W', 13, 2, 1),
(27, 'Fresadora de madera', 25, 89.99, 'Fresadora de madera de 1600W', 13, 2, 1),
(28, 'Soplador de hojas', 20, 39.99, 'Soplador de hojas eléctrico de 3000W', 13, 2, 1),
(29, 'Taladro inalámbrico', 65, 79.99, 'Taladro inalámbrico de litio', 13, 2, 1),
(30, 'Clavos de acero', 200, 5.99, 'Clavos de acero galvanizado', 13, 3, 1),
(31, 'Tornillos hexagonales', 250, 7.99, 'Tornillos hexagonales de acero inoxidable', 13, 3, 1),
(32, 'Tuercas de seguridad', 150, 9.99, 'Tuercas de seguridad con sistema antirrobo', 13, 3, 1),
(33, 'Arandelas de acero', 180, 3.99, 'Arandelas de acero al carbono', 13, 3, 1),
(34, 'Cadena de acero', 120, 15.99, 'Cadena de acero galvanizado por metro', 13, 3, 1),
(35, 'Grillete de acero', 100, 12.99, 'Grillete de acero de alta resistencia', 13, 3, 1),
(36, 'Alambre de púas', 80, 19.99, 'Alambre de púas galvanizado', 13, 3, 1),
(37, 'Pistola de silicona', 60, 14.99, 'Pistola de silicona caliente para uso industrial', 13, 3, 1),
(38, 'Cinta adhesiva', 200, 2.99, 'Rollo de cinta adhesiva de 50 metros', 13, 3, 1),
(39, 'Candado de seguridad', 150, 8.49, 'Candado de seguridad con llave reforzada', 13, 3, 1),
(40, 'Caja de herramientas', 100, 29.99, 'Caja de herramientas de plástico resistente', 13, 3, 1),
(41, 'Escalera de aluminio', 80, 39.99, 'Escalera de aluminio de 6 pies', 13, 3, 1),
(42, 'Hilo de nylon', 120, 4.49, 'Rollo de hilo de nylon de alta resistencia', 13, 3, 1),
(43, 'Trapo de limpieza', 180, 1.99, 'Pack de 5 trapos de limpieza de microfibra', 13, 3, 1),
(44, 'Pintura blanca satinada', 100, 24.99, 'Pintura blanca satinada de 1 galón', 13, 4, 1),
(45, 'Pintura para exteriores', 120, 29.99, 'Pintura para exteriores resistente al agua', 13, 4, 1),
(46, 'Barniz transparente', 80, 19.99, 'Barniz transparente para madera de 500ml', 13, 4, 1),
(47, 'Esmalte sintético', 90, 17.99, 'Esmalte sintético de alta durabilidad', 13, 4, 1),
(48, 'Imprimación para paredes', 110, 14.99, 'Imprimación para paredes de 1 galón', 13, 4, 1),
(49, 'Pintura en aerosol', 150, 9.99, 'Pintura en aerosol de secado rápido', 13, 4, 1),
(50, 'Rodillo de pintura', 200, 6.99, 'Rodillo de pintura de 9 pulgadas', 13, 4, 1),
(51, 'Brocha de pintura', 180, 4.99, 'Brocha de pintura de cerdas suaves', 13, 4, 1),
(52, 'Cinta de enmascarar', 250, 2.99, 'Rollo de cinta de enmascarar de 50 metros', 13, 4, 1),
(53, 'Lija para madera', 220, 3.49, 'Hoja de lija para madera de grano fino', 13, 4, 1),
(54, 'Sellador de grietas', 130, 11.99, 'Sellador de grietas para paredes y techos', 13, 4, 1),
(55, 'Masilla para madera', 100, 5.49, 'Masilla para madera de secado rápido', 13, 4, 1),
(56, 'Removedor de pintura', 70, 8.99, 'Removedor de pintura en gel de 500ml', 13, 4, 1),
(57, 'Brocha angular', 140, 3.99, 'Brocha angular para esquinas y bordes', 13, 4, 1),
(58, 'Cemento Portland', 150, 8.99, 'Saco de cemento Portland de 50kg', 13, 5, 1),
(59, 'Arena de construcción', 200, 5.49, 'Bolsa de arena de construcción de 25kg', 13, 5, 1),
(60, 'Grava para concreto', 180, 6.99, 'Bolsa de grava para concreto de 30kg', 13, 5, 1),
(61, 'Ladrillo de arcilla', 300, 0.99, 'Ladrillo de arcilla estándar', 13, 5, 1),
(62, 'Bloque de concreto', 250, 1.49, 'Bloque de concreto para construcción', 13, 5, 1),
(63, 'Varilla de refuerzo', 220, 4.99, 'Varilla de refuerzo de acero de 1/2 pulgada', 13, 5, 1),
(64, 'Tejas asfálticas', 120, 29.99, 'Paquete de tejas asfálticas para techos', 13, 5, 1),
(65, 'Tablero de madera contrachapada', 100, 19.99, 'Tablero de madera contrachapada de 4x8 pies', 13, 5, 1),
(66, 'Tubo PVC para agua', 180, 3.49, 'Tubo PVC para agua de 3 pulgadas', 13, 5, 1),
(67, 'Tubo PVC para desagüe', 160, 4.49, 'Tubo PVC para desagüe de 4 pulgadas', 13, 5, 1),
(68, 'Adhesivo para azulejos', 140, 8.99, 'Adhesivo para azulejos y cerámica de 1 galón', 13, 5, 1),
(69, 'Pintura para fachadas', 110, 24.99, 'Pintura para fachadas de exteriores', 13, 5, 1),
(70, 'Aislante térmico', 90, 14.99, 'Rollo de aislante térmico de fibra de vidrio', 13, 5, 1),
(71, 'Cal hidratada', 200, 6.99, 'Saco de cal hidratada de 25kg', 13, 5, 1),
(72, 'Tubería de cobre', 150, 12.99, 'Tubería de cobre de 1/2 pulgada', 13, 6, 1),
(73, 'Tubería de PVC para agua', 180, 4.99, 'Tubería de PVC para agua de 3/4 pulgada', 13, 6, 1),
(74, 'Codo de PVC para desagüe', 200, 1.99, 'Codo de PVC para desagüe de 90 grados', 13, 6, 1),
(75, 'Grifo para lavamanos', 160, 19.99, 'Grifo para lavamanos de acero inoxidable', 13, 6, 1),
(76, 'Inodoro de cerámica', 120, 89.99, 'Inodoro de cerámica con tanque de agua', 13, 6, 1),
(77, 'Fregadero de cocina', 100, 129.99, 'Fregadero de cocina de acero inoxidable', 13, 6, 1),
(78, 'Trampa para fregadero', 140, 5.99, 'Trampa para fregadero de PVC', 13, 6, 1),
(79, 'Llave de paso para agua', 180, 7.99, 'Llave de paso para agua de 1/2 pulgada', 13, 6, 1),
(80, 'Desagüe para lavamanos', 160, 3.99, 'Desagüe para lavamanos de 1 1/4 pulgada', 13, 6, 1),
(81, 'Tubo flexible para ducha', 200, 8.99, 'Tubo flexible para ducha de acero inoxidable', 13, 6, 1),
(82, 'Sellador de silicona para baños', 120, 6.49, 'Sellador de silicona para baños y cocinas', 13, 6, 1),
(83, 'Abrazadera para tubería', 180, 2.99, 'Abrazadera para tubería de PVC de 3/4 pulgada', 13, 6, 1),
(84, 'Junta de goma para inodoro', 160, 1.49, 'Junta de goma para inodoro estándar', 13, 6, 1),
(85, 'Cinta de teflón', 200, 0.99, 'Rollo de cinta de teflón para roscas', 13, 6, 1),
(86, 'Cable eléctrico', 200, 2.99, 'Cable eléctrico de 2x1.5mm', 13, 7, 1),
(87, 'Interruptor de luz', 180, 3.49, 'Interruptor de luz unipolar', 13, 7, 1),
(88, 'Enchufe doble', 160, 4.99, 'Enchufe doble con toma de tierra', 13, 7, 1),
(89, 'Bombillo LED', 250, 1.99, 'Bombillo LED de 9W', 13, 7, 1),
(90, 'Foco halógeno', 200, 2.49, 'Foco halógeno de 50W', 13, 7, 1),
(91, 'Tubo fluorescente', 180, 5.99, 'Tubo fluorescente de 18W', 13, 7, 1),
(92, 'Regleta de enchufes', 150, 9.99, 'Regleta de enchufes con protección contra sobretensiones', 13, 7, 1),
(93, 'Timbre inalámbrico', 120, 14.99, 'Timbre inalámbrico con receptor y pulsador', 13, 7, 1),
(94, 'Interruptor diferencial', 140, 19.99, 'Interruptor diferencial para protección de circuitos', 13, 7, 1),
(95, 'Termostato programable', 100, 29.99, 'Termostato programable para control de temperatura', 13, 7, 1),
(96, 'Detector de movimiento', 80, 12.99, 'Detector de movimiento con sensor infrarrojo', 13, 7, 1),
(97, 'Alargador eléctrico', 200, 7.99, 'Alargador eléctrico de 5 metros', 13, 7, 1),
(98, 'Transformador de corriente', 150, 24.99, 'Transformador de corriente de 12V', 13, 7, 1),
(99, 'Regulador de voltaje', 120, 34.99, 'Regulador de voltaje automático de 1000VA', 13, 7, 1),
(100, 'Maceta de terracota', 200, 6.99, 'Maceta de terracota para plantas de interior', 13, 8, 1),
(101, 'Semillas de césped', 180, 9.99, 'Paquete de semillas de césped de temporada', 13, 8, 1),
(102, 'Regadera de jardín', 160, 14.99, 'Regadera de jardín de plástico resistente', 13, 8, 1),
(103, 'Podadora de césped', 150, 34.99, 'Podadora de césped eléctrica de 1200W', 13, 8, 1),
(104, 'Tijeras de podar', 180, 7.99, 'Tijeras de podar de acero inoxidable', 13, 8, 1),
(105, 'Pala de jardín', 200, 12.99, 'Pala de jardín con mango de madera', 13, 8, 1),
(106, 'Rastrillo de jardín', 160, 8.99, 'Rastrillo de jardín con dientes de acero', 13, 8, 1),
(107, 'Manguera de riego', 140, 19.99, 'Manguera de riego de 20 metros', 13, 8, 1),
(108, 'Aspersor de jardín', 120, 24.99, 'Aspersor de jardín oscilante', 13, 8, 1),
(109, 'Fertilizante para plantas', 200, 5.99, 'Fertilizante para plantas de jardín', 13, 8, 1),
(110, 'Sustrato para macetas', 180, 8.49, 'Sustrato para macetas de 5 litros', 13, 8, 1),
(111, 'Césped artificial', 150, 17.99, 'Rollo de césped artificial de 1 metro cuadrado', 13, 8, 1),
(112, 'Escoba de jardín', 160, 10.99, 'Escoba de jardín de cerdas resistentes', 13, 8, 1),
(113, 'Insecticida para plantas', 140, 6.49, 'Insecticida para plantas de jardín', 13, 8, 1),
(114, 'Cerradura de seguridad', 200, 19.99, 'Cerradura de seguridad con cilindro anti-bumping', 13, 9, 1),
(115, 'Cerrojo de puerta', 180, 14.99, 'Cerrojo de puerta de acero inoxidable', 13, 9, 1),
(116, 'Candado de alta seguridad', 160, 24.99, 'Candado de alta seguridad con doble cierre', 13, 9, 1),
(117, 'Cilindro para cerradura', 150, 9.99, 'Cilindro para cerradura de puerta', 13, 9, 1),
(118, 'Copias de llaves', 180, 4.99, 'Copia de llave estándar', 13, 9, 1),
(119, 'Manija para puerta', 200, 7.99, 'Manija para puerta de acero inoxidable', 13, 9, 1),
(120, 'Cadena de seguridad para puerta', 160, 8.99, 'Cadena de seguridad para puerta con cierre reforzado', 13, 9, 1),
(121, 'Mirilla de puerta', 140, 5.99, 'Mirilla de puerta con lente gran angular', 13, 9, 1),
(122, 'Caja fuerte para hogar', 120, 79.99, 'Caja fuerte para hogar con código digital', 13, 9, 1),
(123, 'Bisagra para puerta', 200, 3.99, 'Bisagra para puerta de acero inoxidable', 13, 9, 1),
(124, 'Cerrojo para ventana', 180, 12.99, 'Cerrojo para ventana de seguridad', 13, 9, 1),
(125, 'Cerradura para muebles', 160, 6.99, 'Cerradura para muebles con llave', 13, 9, 1),
(126, 'Escudo protector para cerradura', 140, 8.49, 'Escudo protector para cerradura de puerta', 13, 9, 1),
(127, 'Llave inglesa', 180, 5.99, 'Llave inglesa ajustable de 8 pulgadas', 13, 9, 1),
(128, 'Cámara de seguridad', 100, 49.99, 'Cámara de seguridad HD con visión nocturna', 13, 10, 1),
(129, 'Sistema de alarma para hogar', 80, 129.99, 'Sistema de alarma para hogar con sensores de movimiento', 13, 10, 1),
(130, 'Detector de humo', 120, 19.99, 'Detector de humo y monóxido de carbono', 13, 10, 1),
(131, 'Extintor de incendios', 150, 39.99, 'Extintor de incendios ABC de 2.5 libras', 13, 10, 1),
(132, 'Chaleco reflectante', 200, 7.99, 'Chaleco reflectante de alta visibilidad', 13, 10, 1),
(133, 'Botiquín de primeros auxilios', 180, 29.99, 'Botiquín de primeros auxilios para emergencias', 13, 10, 1),
(134, 'Señal de advertencia', 160, 4.99, 'Señal de advertencia de peligro', 13, 10, 1),
(135, 'Candado de seguridad para bicicleta', 140, 12.99, 'Candado de seguridad para bicicleta con cable de acero', 13, 10, 1),
(136, 'Espejo convexo de seguridad', 120, 34.99, 'Espejo convexo de seguridad para interiores', 13, 10, 1),
(137, 'Cinta antideslizante', 180, 6.49, 'Rollo de cinta antideslizante para escaleras', 13, 10, 1),
(138, 'Luces de emergencia', 150, 17.99, 'Luces de emergencia LED recargables', 13, 10, 1),
(139, 'Alarma para ventana', 130, 9.99, 'Alarma para ventana con sensor magnético', 13, 10, 1),
(140, 'Cerradura para maletas', 160, 8.49, 'Cerradura para maletas con combinación de 3 dígitos', 13, 10, 1),
(141, 'Guantes de seguridad', 200, 5.99, 'Guantes de seguridad con recubrimiento de nitrilo', 13, 10, 1),
(142, 'Bombilla LED', 200, 5.99, 'Bombilla LED de 9W, luz blanca cálida', 13, 11, 1),
(143, 'Foco LED empotrable', 180, 8.99, 'Foco LED empotrable de 7W, luz blanca fría', 13, 11, 1),
(144, 'Lámpara de techo', 160, 34.99, 'Lámpara de techo moderna con pantalla de tela', 13, 11, 1),
(145, 'Lámpara de pie', 140, 49.99, 'Lámpara de pie regulable con base de metal', 13, 11, 1),
(146, 'Aplique de pared', 120, 19.99, 'Aplique de pared con pantalla de vidrio esmerilado', 13, 11, 1),
(147, 'Tira LED', 100, 14.99, 'Tira LED de 5 metros con control remoto', 13, 11, 1),
(148, 'Luz de emergencia LED', 150, 24.99, 'Luz de emergencia LED recargable con sensor de movimiento', 13, 11, 1),
(149, 'Lámpara de escritorio', 130, 12.99, 'Lámpara de escritorio LED con puerto USB', 13, 11, 1),
(150, 'Foco halógeno', 160, 3.99, 'Foco halógeno de 50W, luz blanca neutra', 13, 11, 1),
(151, 'Lámpara colgante', 140, 29.99, 'Lámpara colgante de diseño vintage', 13, 11, 1),
(152, 'Luz solar de jardín', 180, 17.99, 'Luz solar LED para jardín con sensor de crepúsculo', 13, 11, 1),
(153, 'Lámpara de mesa', 120, 24.99, 'Lámpara de mesa táctil con regulador de intensidad', 13, 11, 1),
(154, 'Proyector LED', 100, 79.99, 'Proyector LED de alta potencia para exteriores', 13, 11, 1),
(155, 'Foco empotrable de exterior', 140, 16.99, 'Foco empotrable de exterior con IP65 resistente al agua', 13, 11, 1),
(156, 'Cuadro decorativo', 200, 29.99, 'Cuadro decorativo impreso en lienzo, tamaño 50x70 cm', 13, 12, 1),
(157, 'Cojín decorativo', 180, 12.99, 'Cojín decorativo de tela suave con estampado moderno', 13, 12, 1),
(158, 'Jarrón de cerámica', 160, 19.99, 'Jarrón de cerámica blanco con diseño geométrico', 13, 12, 1),
(159, 'Espejo de pared', 140, 39.99, 'Espejo de pared rectangular con marco de madera', 13, 12, 1),
(160, 'Reloj de pared', 120, 24.99, 'Reloj de pared analógico de diseño minimalista', 13, 12, 1),
(161, 'Estantería flotante', 100, 34.99, 'Estantería flotante de madera para pared, 60 cm', 13, 12, 1),
(162, 'Lámpara de salón', 150, 49.99, 'Lámpara de salón de pie con pantalla de tela', 13, 12, 1),
(163, 'Cortinas decorativas', 130, 17.99, 'Cortinas decorativas de tela opaca, juego de dos paneles', 13, 12, 1),
(164, 'Figura decorativa', 160, 9.99, 'Figura decorativa de resina con acabado plateado', 13, 12, 1),
(165, 'Candelabro de mesa', 140, 14.99, 'Candelabro de mesa de metal con soporte para tres velas', 13, 12, 1),
(166, 'Tapete de área', 180, 29.99, 'Tapete de área tejido a mano de estilo bohemio, 120x180 cm', 13, 12, 1),
(167, 'Marco de fotos', 120, 7.99, 'Marco de fotos de madera para 4 fotos, color nogal', 13, 12, 1),
(168, 'Portavelas decorativo', 140, 8.99, 'Portavelas decorativo de cristal tallado', 13, 12, 1),
(169, 'Centro de mesa', 160, 19.99, 'Centro de mesa decorativo con base de metal y cristal', 13, 12, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_usuario`
--

CREATE TABLE `tb_usuario` (
  `idUsuario` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `apellido` varchar(30) NOT NULL,
  `usuario` varchar(15) NOT NULL,
  `password` varchar(15) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `estado` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tb_usuario`
--

INSERT INTO `tb_usuario` (`idUsuario`, `nombre`, `apellido`, `usuario`, `password`, `telefono`, `estado`) VALUES
(1, 'Victor Omar', 'Jaimes Alvarado', 'P4NCHOG4MES', 'qwerty', '7064-9145', 1),
(3, 'Bryan Steve', 'Benitez Benavides', 'Bryan', 'Bryan123', '2273-6000', 1),
(4, 'Anthony Geovanni', 'Mejía Mejía', 'Anthony', 'Mejiax2', '2257-7777', 1),
(5, 'Pablo', 'Manfredy', 'Pablo', '123', '651233', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `tb_cabecera_venta`
--
ALTER TABLE `tb_cabecera_venta`
  ADD PRIMARY KEY (`idCabeceraVenta`);

--
-- Indices de la tabla `tb_categoria`
--
ALTER TABLE `tb_categoria`
  ADD PRIMARY KEY (`idCategoria`);

--
-- Indices de la tabla `tb_cliente`
--
ALTER TABLE `tb_cliente`
  ADD PRIMARY KEY (`idCliente`);

--
-- Indices de la tabla `tb_detalle_venta`
--
ALTER TABLE `tb_detalle_venta`
  ADD PRIMARY KEY (`idDetalleVenta`);

--
-- Indices de la tabla `tb_producto`
--
ALTER TABLE `tb_producto`
  ADD PRIMARY KEY (`idProducto`);

--
-- Indices de la tabla `tb_usuario`
--
ALTER TABLE `tb_usuario`
  ADD PRIMARY KEY (`idUsuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `tb_cabecera_venta`
--
ALTER TABLE `tb_cabecera_venta`
  MODIFY `idCabeceraVenta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tb_categoria`
--
ALTER TABLE `tb_categoria`
  MODIFY `idCategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `tb_cliente`
--
ALTER TABLE `tb_cliente`
  MODIFY `idCliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `tb_detalle_venta`
--
ALTER TABLE `tb_detalle_venta`
  MODIFY `idDetalleVenta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `tb_producto`
--
ALTER TABLE `tb_producto`
  MODIFY `idProducto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT de la tabla `tb_usuario`
--
ALTER TABLE `tb_usuario`
  MODIFY `idUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
--
-- Base de datos: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------