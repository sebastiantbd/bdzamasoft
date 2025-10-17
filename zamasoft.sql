-- phpMyAdmin SQL Dump
-- version 5.0.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 17-10-2025 a las 05:09:49
-- Versión del servidor: 10.4.11-MariaDB
-- Versión de PHP: 7.4.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `zamasoft`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `abonos_pago`
--

CREATE TABLE `abonos_pago` (
  `codigo_abono` int(11) NOT NULL,
  `codigo_pago` int(11) DEFAULT 1,
  `fecha` date DEFAULT NULL,
  `deuda` int(11) DEFAULT NULL,
  `abono` int(11) DEFAULT NULL,
  `saldo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `abonos_pago`
--

INSERT INTO `abonos_pago` (`codigo_abono`, `codigo_pago`, `fecha`, `deuda`, `abono`, `saldo`) VALUES
(120, 71, '2020-06-30', 50000, 25000, 25000),
(121, 72, '2020-07-02', 430000, 30000, 400000),
(122, 73, '2020-09-02', 260000, 200000, 60000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuenta_cobro`
--

CREATE TABLE `cuenta_cobro` (
  `codigo_cuenta_cobro` int(11) NOT NULL,
  `numero_cuenta` int(11) DEFAULT NULL,
  `nit` varchar(20) DEFAULT NULL,
  `id_usuario_inmueble` int(11) DEFAULT NULL,
  `codigo_month` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `monto_por_cancelar` int(11) DEFAULT NULL,
  `porMora` float DEFAULT NULL,
  `estado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `cuenta_cobro`
--

INSERT INTO `cuenta_cobro` (`codigo_cuenta_cobro`, `numero_cuenta`, `nit`, `id_usuario_inmueble`, `codigo_month`, `fecha`, `monto_por_cancelar`, `porMora`, `estado`) VALUES
(203, 7894561, '88882828-2', 14, 7, '2020-06-30', 25000, 1.5, 0),
(204, 97482674, '43528407', 14, 7, '2020-07-02', 40000, 1.5, 0),
(205, 97482674, '43528407', 14, 7, '2020-07-02', 40000, 1.5, 0),
(206, 798584151, '799284158', 15, 7, '2020-07-02', 400000, 1.5, 1),
(207, 78944182, '852854187', 15, 7, '2020-07-10', 499999, 1.5, 0),
(208, 9852515, '43528815', 16, 7, '2020-09-02', 50000, 1.5, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inmueble`
--

CREATE TABLE `inmueble` (
  `codigo_inmueble` int(11) NOT NULL,
  `numero_matricula` int(11) DEFAULT NULL,
  `tipo` varchar(15) DEFAULT NULL,
  `torre` varchar(15) DEFAULT NULL,
  `numero` int(11) DEFAULT NULL,
  `metros` int(11) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `inmueble`
--

INSERT INTO `inmueble` (`codigo_inmueble`, `numero_matricula`, `tipo`, `torre`, `numero`, `metros`, `estado`) VALUES
(11, 987456321, 'Apartamento l', 'C', 206, 20, 1),
(12, 12345613, 'Apartamento', 'C', 123, 20, 1),
(13, 998412, 'Aparta Studio', 'B', 311, 105, 1),
(14, 998418, 'Apartelujo', 'D', 1201, 125, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `month`
--

CREATE TABLE `month` (
  `codigo_month` int(11) NOT NULL,
  `mes` varchar(10) DEFAULT NULL,
  `tarifa` varchar(40) DEFAULT NULL,
  `porcentaje` float DEFAULT NULL,
  `fecha` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `month`
--

INSERT INTO `month` (`codigo_month`, `mes`, `tarifa`, `porcentaje`, `fecha`) VALUES
(7, 'Enero', '700000', 20, '2020-06-15'),
(8, 'Febraro', '8', 800000, '2020-09-02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `codigo_pago` int(11) NOT NULL,
  `codigo_cuenta_cobro` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `codigo_tipo_pago` int(11) DEFAULT NULL,
  `monto_cancelado` int(11) DEFAULT NULL,
  `monto_a_pagar` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`codigo_pago`, `codigo_cuenta_cobro`, `fecha`, `codigo_tipo_pago`, `monto_cancelado`, `monto_a_pagar`) VALUES
(71, 203, '2020-06-30', 12, 425000, 450000),
(72, 206, '2020-07-01', 12, 50000, 450000),
(73, 208, '2020-09-01', 13, 440000, 500000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `id_reportes` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `codigo_cuenta_cobro` int(11) DEFAULT NULL,
  `id_reporte_detalle` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes_detalle`
--

CREATE TABLE `reportes_detalle` (
  `id_reporte_detalle` int(11) NOT NULL,
  `estado` varchar(10) DEFAULT NULL,
  `pdf` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL,
  `rol` varchar(50) NOT NULL,
  `estado` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `rol`, `estado`) VALUES
(1, 'Administrador', '1'),
(2, 'Propietario', '1'),
(3, 'Inquilino', '1'),
(24, 'El Patron', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_documento`
--

CREATE TABLE `tipo_documento` (
  `id_tipo_documento` int(11) NOT NULL,
  `documento` varchar(29) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `tipo_documento`
--

INSERT INTO `tipo_documento` (`id_tipo_documento`, `documento`) VALUES
(1, 'Cedula de Ciudadania'),
(2, 'Tarjeta de Identidad'),
(3, 'Cedula de Extranjeria'),
(5, 'Visa Cheguen ');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_pago`
--

CREATE TABLE `tipo_pago` (
  `codigo_tipo_pago` int(11) NOT NULL,
  `tipo_pago` varchar(20) DEFAULT NULL,
  `descripcion` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `tipo_pago`
--

INSERT INTO `tipo_pago` (`codigo_tipo_pago`, `tipo_pago`, `descripcion`) VALUES
(12, 'Administración SA ', 'PagoAdministración '),
(13, 'Atraso', 'Se le atraso el pago papu');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nombres` varchar(30) NOT NULL,
  `apellidos` varchar(30) NOT NULL,
  `id_tipo_documento` int(11) DEFAULT NULL,
  `numero_documento` int(11) DEFAULT NULL,
  `id_rol` int(11) DEFAULT NULL,
  `telefono` varchar(30) NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `estado` varchar(15) NOT NULL,
  `clave` varchar(100) NOT NULL,
  `correo` varchar(30) NOT NULL,
  `correo_recuperacion` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombres`, `apellidos`, `id_tipo_documento`, `numero_documento`, `id_rol`, `telefono`, `fecha_nacimiento`, `estado`, `clave`, `correo`, `correo_recuperacion`) VALUES
(117, 'Mateo', 'Gomez ', 1, 987456321, 1, '987456321', '2004-05-08', '0', 'e807f1fcf82d132f9bb018ca6738a19f', 'atehortuamateo123@gmail.com', 'atehortuamateo123@gmail.com'),
(118, '123456789', '1234567890', 1, 123456789, 3, '123456789', '2005-05-18', '1', 'c5fc9817964feacbd72ecbd5e8cd9c1a', '13123132132321311', '213213213213213213313'),
(119, '', '', NULL, 0, 3, '', '0000-00-00', '1', 'e807f1fcf82d132f9bb018ca6738a19f', '', ''),
(120, 'sfsdfsdfdsfsdfds', 'edadfadfdfdsfsd', 1, 324324234, 3, '3323434324', '2005-05-27', '1', 'e807f1fcf82d132f9bb018ca6738a19f', 'atehortuamateo1234@gmail.com', 'atehortuamateo1234@gmail.com'),
(121, 'Administrador', 'Prueba', 1, 98765432, 1, '123456789', '2000-01-01', '1', 'e807f1fcf82d132f9bb018ca6738a19f', 'admin@gmail.com', 'admin@gmail.com'),
(122, 'Edilma', 'Posada', 1, 42992538, 3, '4019166', '2000-02-02', '1', 'e807f1fcf82d132f9bb018ca6738a19f', 'eposada@gmail.com', 'eposada@gmail.com'),
(123, 'Sebastian', 'Taborda', 1, 1000195233, 2, '4018166', '2000-09-07', '1', 'e807f1fcf82d132f9bb018ca6738a19f', 'staborda07@gmail.com', 'staborda07@gmail.com'),
(124, 'Sebastian', 'Taborda Posada', 1, 1000195233, 1, '3053943278', '2000-09-07', '1', '1873f25c62381d5e7a9f4b2eb94a5514', 'sebastiantbd07@gmail.com', 'sebastiantbd07@gmail.com'),
(125, 'Pepito XD', 'Perez Lopez', 1, 58963792, 1, '25100936', '1993-02-10', '0', 'e807f1fcf82d132f9bb018ca6738a19f', 'perez@gmail.com', 'perez@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_inmueble`
--

CREATE TABLE `usuario_inmueble` (
  `id_usuario_inmueble` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `codigo_inmueble` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `usuario_inmueble`
--

INSERT INTO `usuario_inmueble` (`id_usuario_inmueble`, `id_usuario`, `codigo_inmueble`) VALUES
(14, 117, 11),
(15, 123, 13),
(16, 125, 14);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `abonos_pago`
--
ALTER TABLE `abonos_pago`
  ADD PRIMARY KEY (`codigo_abono`),
  ADD UNIQUE KEY `codigo_pago` (`codigo_pago`) USING BTREE;

--
-- Indices de la tabla `cuenta_cobro`
--
ALTER TABLE `cuenta_cobro`
  ADD PRIMARY KEY (`codigo_cuenta_cobro`),
  ADD KEY `cc_codigo_month` (`codigo_month`),
  ADD KEY `cc_id_usuario_inmueble` (`id_usuario_inmueble`) USING BTREE;

--
-- Indices de la tabla `inmueble`
--
ALTER TABLE `inmueble`
  ADD PRIMARY KEY (`codigo_inmueble`);

--
-- Indices de la tabla `month`
--
ALTER TABLE `month`
  ADD PRIMARY KEY (`codigo_month`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`codigo_pago`),
  ADD KEY `p_codigo_tipo_pago` (`codigo_tipo_pago`),
  ADD KEY `p_codigo_cuenta_cobro` (`codigo_cuenta_cobro`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`id_reportes`),
  ADD KEY `r_id_usuario` (`id_usuario`),
  ADD KEY `r_codigo_cuenta_cobro` (`codigo_cuenta_cobro`),
  ADD KEY `r_id_reporte_detalle` (`id_reporte_detalle`);

--
-- Indices de la tabla `reportes_detalle`
--
ALTER TABLE `reportes_detalle`
  ADD PRIMARY KEY (`id_reporte_detalle`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `tipo_documento`
--
ALTER TABLE `tipo_documento`
  ADD PRIMARY KEY (`id_tipo_documento`);

--
-- Indices de la tabla `tipo_pago`
--
ALTER TABLE `tipo_pago`
  ADD PRIMARY KEY (`codigo_tipo_pago`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD KEY `d_id_tipo_documento` (`id_tipo_documento`),
  ADD KEY `ur_id_rol` (`id_rol`);

--
-- Indices de la tabla `usuario_inmueble`
--
ALTER TABLE `usuario_inmueble`
  ADD PRIMARY KEY (`id_usuario_inmueble`),
  ADD KEY `ui_id_usuario` (`id_usuario`),
  ADD KEY `ui_codigo_inmueble` (`codigo_inmueble`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `abonos_pago`
--
ALTER TABLE `abonos_pago`
  MODIFY `codigo_abono` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT de la tabla `cuenta_cobro`
--
ALTER TABLE `cuenta_cobro`
  MODIFY `codigo_cuenta_cobro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT de la tabla `inmueble`
--
ALTER TABLE `inmueble`
  MODIFY `codigo_inmueble` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `month`
--
ALTER TABLE `month`
  MODIFY `codigo_month` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `codigo_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT de la tabla `reportes`
--
ALTER TABLE `reportes`
  MODIFY `id_reportes` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reportes_detalle`
--
ALTER TABLE `reportes_detalle`
  MODIFY `id_reporte_detalle` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `tipo_documento`
--
ALTER TABLE `tipo_documento`
  MODIFY `id_tipo_documento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `tipo_pago`
--
ALTER TABLE `tipo_pago`
  MODIFY `codigo_tipo_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126;

--
-- AUTO_INCREMENT de la tabla `usuario_inmueble`
--
ALTER TABLE `usuario_inmueble`
  MODIFY `id_usuario_inmueble` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `abonos_pago`
--
ALTER TABLE `abonos_pago`
  ADD CONSTRAINT `ap_codigo_pago` FOREIGN KEY (`codigo_pago`) REFERENCES `pago` (`codigo_pago`);

--
-- Filtros para la tabla `cuenta_cobro`
--
ALTER TABLE `cuenta_cobro`
  ADD CONSTRAINT `cc_codigo_month` FOREIGN KEY (`codigo_month`) REFERENCES `month` (`codigo_month`),
  ADD CONSTRAINT `cc_id_usuario_inmueble` FOREIGN KEY (`id_usuario_inmueble`) REFERENCES `usuario_inmueble` (`id_usuario_inmueble`);

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `p_codigo_cuenta_cobro` FOREIGN KEY (`codigo_cuenta_cobro`) REFERENCES `cuenta_cobro` (`codigo_cuenta_cobro`),
  ADD CONSTRAINT `p_codigo_tipo_pago` FOREIGN KEY (`codigo_tipo_pago`) REFERENCES `tipo_pago` (`codigo_tipo_pago`);

--
-- Filtros para la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD CONSTRAINT `r_codigo_cuenta_cobro` FOREIGN KEY (`codigo_cuenta_cobro`) REFERENCES `cuenta_cobro` (`codigo_cuenta_cobro`),
  ADD CONSTRAINT `r_id_reporte_detalle` FOREIGN KEY (`id_reporte_detalle`) REFERENCES `reportes_detalle` (`id_reporte_detalle`),
  ADD CONSTRAINT `r_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `d_id_tipo_documento` FOREIGN KEY (`id_tipo_documento`) REFERENCES `tipo_documento` (`id_tipo_documento`),
  ADD CONSTRAINT `ur_id_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`);

--
-- Filtros para la tabla `usuario_inmueble`
--
ALTER TABLE `usuario_inmueble`
  ADD CONSTRAINT `ui_codigo_inmueble` FOREIGN KEY (`codigo_inmueble`) REFERENCES `inmueble` (`codigo_inmueble`),
  ADD CONSTRAINT `ui_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
