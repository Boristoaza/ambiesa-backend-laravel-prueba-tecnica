-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 31-12-2026 a las 04:15:43
-- Versión del servidor: 10.11.20-MariaDB
-- Versión de PHP: 8.6.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `PruebaGF`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `identificacion` varchar(20) NOT NULL,
  `nombre_usuario` varchar(50) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `celular` varchar(10) DEFAULT NULL,
  `telefono` varchar(10) DEFAULT NULL,
  `correo_personal` varchar(150) NOT NULL,
  `estado_civil` varchar(20) NOT NULL,
  `sexo` varchar(20) NOT NULL,
  `direccion` text NOT NULL,
  `fecha_registro` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `identificacion`, `nombre_usuario`, `apellidos`, `nombres`, `fecha_nacimiento`, `celular`, `telefono`, `correo_personal`, `estado_civil`, `sexo`, `direccion`, `fecha_registro`) VALUES
(1, '0923456789', 'isaac', 'Toaza', 'Boris', '2000-05-15', '0998765432', NULL, 'boris.toaza@gmail.com', 'Soltero', 'Masculino', 'Guayaquil, Ecuador', '2026-12-31 00:28:10'),
(3, '1111111111', 'Roberto_Toaza', 'toaza', 'saul', '2026-12-08', '1111111111', '1111111111', 'saul@gmail.com', 'Divorciado', 'Masculino', 'Mapasingue', '2026-12-31 02:33:13'),
(4, '4444444444', 'julio', 'plua', 'Boris', '2026-12-26', '2222222222', '5555555555', 'b@gmail.com', 'Casado', 'Masculino', 'Mapasingue', '2026-12-31 02:36:23');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;