-- phpMyAdmin SQL Dump
-- version 5.1.0
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 18-09-2025 a las 19:46:41
-- Versión del servidor: 10.4.18-MariaDB
-- Versión de PHP: 8.0.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `appJapon`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `idCategoria` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`idCategoria`, `nombre`) VALUES
(1, 'Ventas'),
(2, 'test');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `idProductos` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `idCategoria` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`idProductos`, `nombre`, `descripcion`, `precio`, `idCategoria`) VALUES
(1, 'Mouse', 'gamer', '20.00', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tblRol`
--

CREATE TABLE `tblRol` (
  `idRol` int(11) NOT NULL,
  `descripcionRol` varchar(100) DEFAULT NULL,
  `estadoRol` char(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tblRol`
--

INSERT INTO `tblRol` (`idRol`, `descripcionRol`, `estadoRol`) VALUES
(1, 'Administrador', 'A'),
(2, 'Estudiante', 'A'),
(3, 'Cliente', 'A'),
(4, 'Ventas', 'A'),
(5, 'test', 'a');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tblUsuario`
--

CREATE TABLE `tblUsuario` (
  `idUsuario` int(11) NOT NULL,
  `cedulaUsuario` varchar(15) DEFAULT NULL,
  `nombresUsuario` varchar(100) DEFAULT NULL,
  `apellidosUsuarios` varchar(100) DEFAULT NULL,
  `correoUsuario` varchar(100) DEFAULT NULL,
  `nomloginUsuario` varchar(100) DEFAULT NULL,
  `contraseniaUsario` varchar(100) DEFAULT NULL,
  `idRol` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tblUsuario`
--

INSERT INTO `tblUsuario` (`idUsuario`, `cedulaUsuario`, `nombresUsuario`, `apellidosUsuarios`, `correoUsuario`, `nomloginUsuario`, `contraseniaUsario`, `idRol`) VALUES
(1, '1750982405', 'David Efrain', 'Navarrete Morales', 'davidnava1998efrain@outlook.com', 'dnavarrete', '123abc', 1),
(2, '1710962836', 'Juan', 'Perez', 'prez@itsj.com', 'jperez', '123456', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`idCategoria`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`idProductos`),
  ADD KEY `FK_IDCAT` (`idCategoria`);

--
-- Indices de la tabla `tblRol`
--
ALTER TABLE `tblRol`
  ADD PRIMARY KEY (`idRol`);

--
-- Indices de la tabla `tblUsuario`
--
ALTER TABLE `tblUsuario`
  ADD PRIMARY KEY (`idUsuario`),
  ADD KEY `FK_IDROL` (`idRol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `idCategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `idProductos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tblRol`
--
ALTER TABLE `tblRol`
  MODIFY `idRol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `tblUsuario`
--
ALTER TABLE `tblUsuario`
  MODIFY `idUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `FK_IDCAT` FOREIGN KEY (`idCategoria`) REFERENCES `categorias` (`idCategoria`);

--
-- Filtros para la tabla `tblUsuario`
--
ALTER TABLE `tblUsuario`
  ADD CONSTRAINT `FK_IDROL` FOREIGN KEY (`idRol`) REFERENCES `tblRol` (`idRol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
