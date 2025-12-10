-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-12-2025 a las 21:19:33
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
-- Base de datos: `inder_e_sports`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comuna_barrio`
--

CREATE TABLE `comuna_barrio` (
  `id` int(11) NOT NULL,
  `COMUNA` varchar(45) NOT NULL,
  `barrio` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `comuna_barrio`
--

INSERT INTO `comuna_barrio` (`id`, `COMUNA`, `barrio`) VALUES
(1, 'Comuna 1', 'La Candelaria'),
(2, 'Comuna 2', 'Santa Cruz'),
(3, 'Comuna 3', 'Manrique'),
(4, 'Comuna 4', 'Aranjuez'),
(5, 'Comuna 5', 'Castilla'),
(6, 'Comuna 6', 'Doce de Octubre'),
(7, 'Comuna 7', 'Robledo'),
(8, 'Comuna 8', 'Villa Hermosa'),
(9, 'Comuna 9', 'Buenos Aires'),
(10, 'Comuna 10', 'La Playa'),
(11, 'Comuna 11', 'Laureles'),
(12, 'Comuna 12', 'La América'),
(13, 'Comuna 13', 'San Javier'),
(14, 'Comuna 14', 'El Poblado'),
(15, 'Comuna 15', 'Guayabal'),
(16, 'Comuna 16', 'Belén'),
(17, 'Comuna 50', 'San Cristóbal'),
(18, 'Comuna 60', 'San Antonio'),
(19, 'Comuna 70', 'Altavista'),
(20, 'Comuna 80', 'San Sebastián');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `consola`
--

CREATE TABLE `consola` (
  `id` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `numero_serie` varchar(45) NOT NULL,
  `existencia_inventario` int(11) NOT NULL,
  `dir_ip` varchar(45) DEFAULT NULL,
  `dir_mac` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `consola`
--

INSERT INTO `consola` (`id`, `nombre`, `numero_serie`, `existencia_inventario`, `dir_ip`, `dir_mac`) VALUES
(1, 'PlayStation 5', 'PS5-0001', 5, '192.168.1.10', 'AA:BB:CC:11:22:01'),
(2, 'Xbox Series X', 'XSX-0002', 4, '192.168.1.11', 'AA:BB:CC:11:22:02'),
(3, 'Nintendo Switch', 'SWITCH-0003', 6, '192.168.1.12', 'AA:BB:CC:11:22:03'),
(4, 'PlayStation 4', 'PS4-0004', 3, '192.168.1.13', 'AA:BB:CC:11:22:04'),
(5, 'Xbox One', 'XONE-0005', 2, '192.168.1.14', 'AA:BB:CC:11:22:05'),
(6, 'PC Gamer', 'PCG-0006', 10, '192.168.1.15', 'AA:BB:CC:11:22:06'),
(7, 'PC Gamer', 'PCG-0007', 8, '192.168.1.16', 'AA:BB:CC:11:22:07'),
(8, 'Nintendo Wii', 'WII-0008', 4, '192.168.1.17', 'AA:BB:CC:11:22:08'),
(9, 'PlayStation 3', 'PS3-0009', 1, '192.168.1.18', 'AA:BB:CC:11:22:09'),
(10, 'Xbox 360', 'X360-0010', 2, '192.168.1.19', 'AA:BB:CC:11:22:10'),
(11, 'Steam Deck', 'STEAM-0011', 2, '192.168.1.20', 'AA:BB:CC:11:22:11'),
(12, 'Meta Quest 2', 'MQ2-0012', 3, '192.168.1.21', 'AA:BB:CC:11:22:12'),
(13, 'PS Vita', 'PSV-0013', 1, '192.168.1.22', 'AA:BB:CC:11:22:13'),
(14, 'Nintendo 3DS', '3DS-0014', 2, '192.168.1.23', 'AA:BB:CC:11:22:14'),
(15, 'Nintendo Switch', 'SWITCH-0015', 5, '192.168.1.24', 'AA:BB:CC:11:22:15'),
(16, 'Gaming Laptop', 'ROG-0016', 4, '192.168.1.25', 'AA:BB:CC:11:22:16'),
(17, 'Gaming Laptop', 'PRED-0017', 3, '192.168.1.26', 'AA:BB:CC:11:22:17'),
(18, 'Meta Quest 3', 'MQ3-0018', 2, '192.168.1.27', 'AA:BB:CC:11:22:18'),
(19, 'Nintendo Wii U', 'WIIU-0019', 1, '192.168.1.28', 'AA:BB:CC:11:22:19'),
(20, 'Meta Quest 2', 'MQ2-0020', 4, '192.168.1.29', 'AA:BB:CC:11:22:20');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `control`
--

CREATE TABLE `control` (
  `id` int(11) NOT NULL,
  `numero_serie` varchar(45) DEFAULT NULL,
  `tipo` varchar(45) DEFAULT NULL,
  `CONSOLA_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `control`
--

INSERT INTO `control` (`id`, `numero_serie`, `tipo`, `CONSOLA_id`) VALUES
(1, 'CTRL-PS5-01', 'Inalámbrico', 1),
(2, 'CTRL-XSX-01', 'Inalámbrico', 2),
(3, 'CTRL-SW-01', 'Inalámbrico', 3),
(4, 'CTRL-PS4-01', 'Inalámbrico', 4),
(5, 'CTRL-XO-01', 'Inalámbrico', 5),
(6, 'CTRL-PC-01', 'USB', 6),
(7, 'CTRL-PC-02', 'USB', 7),
(8, 'CTRL-WII-01', 'Infrarrojo', 8),
(9, 'CTRL-PS3-01', 'Inalámbrico', 9),
(10, 'CTRL-360-01', 'Inalámbrico', 10),
(11, 'CTRL-STEAM-01', 'Inalámbrico', 11),
(12, 'CTRL-MQ2-01', 'Bluetooth', 12),
(13, 'CTRL-PSV-01', 'Inalámbrico', 13),
(14, 'CTRL-3DS-01', 'Integrado', 14),
(15, 'CTRL-SW-02', 'Inalámbrico', 15),
(16, 'CTRL-ROG-01', 'USB', 16),
(17, 'CTRL-PRED-01', 'USB', 17),
(18, 'CTRL-MQ3-01', 'Bluetooth', 18),
(19, 'CTRL-WIIU-01', 'Inalámbrico', 19),
(20, 'CTRL-MQ2-02', 'Bluetooth', 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipo_juego`
--

CREATE TABLE `equipo_juego` (
  `id` int(11) NOT NULL,
  `nombre` varchar(45) DEFAULT NULL,
  `horas` int(11) NOT NULL,
  `nivel` int(11) NOT NULL,
  `juego` varchar(45) DEFAULT NULL,
  `JUEGO_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `equipo_juego`
--

INSERT INTO `equipo_juego` (`id`, `nombre`, `horas`, `nivel`, `juego`, `JUEGO_id`) VALUES
(1, 'Alpha Strikers', 120, 5, 'Fortnite', 1),
(2, 'Los Tiburones', 80, 3, 'Valorant', 3),
(3, 'Furia Roja', 200, 6, 'FIFA 24', 2),
(4, 'Team Smash', 140, 4, 'Super Smash Bros', 9),
(5, 'Esports Medellín', 300, 7, 'League of Legends', 8),
(6, 'Gamers Elite', 90, 3, 'Rocket League', 7),
(7, 'Clan Titan', 210, 6, 'Apex Legends', 5),
(8, 'Los Halcones', 130, 4, 'Minecraft', 4),
(9, 'Golden Shot', 160, 5, 'CSGO 2', 16),
(10, 'Velocity X', 170, 5, 'Forza Horizon 5', 18),
(11, 'Blue Dragons', 180, 5, 'Warzone', 6),
(12, 'Shadow Ops', 140, 4, 'Overwatch 2', 15),
(13, 'Ghost Riders', 220, 6, 'PUBG', 17),
(14, 'Racing Kings', 250, 7, 'Gran Turismo 7', 10),
(15, 'Royal Smash', 100, 3, 'Mario Kart 8', 14),
(16, 'Emerald Squad', 200, 6, 'Zelda BOTW', 13),
(17, 'Power Stars', 160, 4, 'Animal Crossing', 19),
(18, 'Storm Hunters', 140, 4, 'Halo Infinite', 12),
(19, 'Galaxy One', 300, 7, 'GTA V', 20),
(20, 'Electro Wolves', 190, 5, 'NBA 2K24', 11);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `juego`
--

CREATE TABLE `juego` (
  `id` int(11) NOT NULL,
  `nombre` varchar(45) DEFAULT NULL,
  `clasificiacion_ESRB` varchar(45) DEFAULT NULL,
  `estudio_dev` varchar(45) DEFAULT NULL,
  `plataformas_disponibles` varchar(45) DEFAULT NULL,
  `numero_jugadores` varchar(45) DEFAULT NULL,
  `tipo` varchar(45) DEFAULT NULL,
  `existencias_inventario` int(11) DEFAULT NULL,
  `PLATAFORMA_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `juego`
--

INSERT INTO `juego` (`id`, `nombre`, `clasificiacion_ESRB`, `estudio_dev`, `plataformas_disponibles`, `numero_jugadores`, `tipo`, `existencias_inventario`, `PLATAFORMA_id`) VALUES
(1, 'Fortnite', 'T', 'Epic Games', 'PC/PS/XBOX/SWITCH', '100', 'Battle Royale', 30, 6),
(2, 'FIFA 24', 'E', 'EA Sports', 'PS/XBOX/PC', '22', 'Deportes', 15, 2),
(3, 'Valorant', 'T', 'Riot Games', 'PC', '10', 'Shooter', 20, 6),
(4, 'Minecraft', 'E', 'Mojang', 'PC/PS/XBOX/SWITCH', '8', 'Sandbox', 25, 5),
(5, 'Apex Legends', 'T', 'Respawn', 'PC/PS/XBOX', '60', 'Battle Royale', 18, 1),
(6, 'Call of Duty Warzone', 'M', 'Activision', 'PC/PS/XBOX', '150', 'Shooter', 40, 3),
(7, 'Rocket League', 'E', 'Psyonix', 'PC/PS/XBOX/SWITCH', '8', 'Deportes', 12, 4),
(8, 'League of Legends', 'T', 'Riot Games', 'PC', '10', 'MOBA', 10, 13),
(9, 'Super Smash Bros', 'E10', 'Nintendo', 'Switch', '8', 'Peleas', 14, 5),
(10, 'Gran Turismo 7', 'E', 'Polyphony', 'PS5', '2', 'Carreras', 8, 2),
(11, 'NBA 2K24', 'E', '2K', 'PS/XBOX/PC', '10', 'Deportes', 12, 3),
(12, 'Halo Infinite', 'T', '343 Industries', 'XBOX', '16', 'Shooter', 9, 4),
(13, 'Zelda BOTW', 'E10', 'Nintendo', 'Switch', '1', 'Aventura', 11, 5),
(14, 'Mario Kart 8', 'E', 'Nintendo', 'Switch', '4', 'Carreras', 21, 5),
(15, 'Overwatch 2', 'T', 'Blizzard', 'PC/PS/XBOX', '10', 'Shooter', 19, 1),
(16, 'CSGO 2', 'M', 'Valve', 'PC', '10', 'Shooter', 23, 6),
(17, 'PUBG', 'M', 'Krafton', 'PC/PS/XBOX', '100', 'Battle Royale', 17, 3),
(18, 'Forza Horizon 5', 'E', 'Playground', 'XBOX/PC', '12', 'Carreras', 14, 4),
(19, 'Animal Crossing', 'E', 'Nintendo', 'Switch', '4', 'Social', 18, 5),
(20, 'GTA V', 'M', 'Rockstar', 'PC/PS/XBOX', '30', 'Acción', 30, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `logro_trofeo`
--

CREATE TABLE `logro_trofeo` (
  `id` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `puntos_req` int(11) NOT NULL,
  `JUEGO_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `logro_trofeo`
--

INSERT INTO `logro_trofeo` (`id`, `nombre`, `puntos_req`, `JUEGO_id`) VALUES
(1, 'As del Battle Royale', 1000, 1),
(2, 'Goleador Supremo', 500, 2),
(3, 'Maestro del Valor', 700, 3),
(4, 'Constructor Pro', 450, 4),
(5, 'Leyenda Apex', 800, 5),
(6, 'Precision Sniper', 900, 6),
(7, 'Rey del Rocket', 600, 7),
(8, 'Campeón MOBA', 700, 8),
(9, 'Smash Legend', 650, 9),
(10, 'Piloto Elite', 500, 10),
(11, 'Rey del Baloncesto', 400, 11),
(12, 'Guardián del Halo', 850, 12),
(13, 'Héroe de Hyrule', 900, 13),
(14, 'Rey del Kart', 300, 14),
(15, 'Táctico OW', 750, 15),
(16, 'Terror CS2', 900, 16),
(17, 'Superviviente PUBG', 950, 17),
(18, 'Horizon Master', 880, 18),
(19, 'Islander Pro', 350, 19),
(20, 'Líder de Pandilla', 700, 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plataforma`
--

CREATE TABLE `plataforma` (
  `id` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `marca` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `plataforma`
--

INSERT INTO `plataforma` (`id`, `nombre`, `marca`) VALUES
(1, 'PlayStation 4', 'Sony'),
(2, 'PlayStation 5', 'Sony'),
(3, 'Xbox One', 'Microsoft'),
(4, 'Xbox Series X', 'Microsoft'),
(5, 'Nintendo Switch', 'Nintendo'),
(6, 'PC Gamer', 'Custom'),
(7, 'Steam Deck', 'Valve'),
(8, 'Meta Quest 2', 'Meta'),
(9, 'Nintendo Wii U', 'Nintendo'),
(10, 'Nintendo 3DS', 'Nintendo'),
(11, 'PlayStation 3', 'Sony'),
(12, 'Xbox 360', 'Microsoft'),
(13, 'PC Esports', 'Custom'),
(14, 'PS Vita', 'Sony'),
(15, 'Nintendo Wii', 'Nintendo'),
(16, 'Gaming Laptop', 'Asus ROG'),
(17, 'Gaming Laptop', 'Acer Predator'),
(18, 'Smartphone', 'Samsung'),
(19, 'Smartphone', 'iPhone'),
(20, 'Meta Quest 3', 'Meta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesion_entrenamiento`
--

CREATE TABLE `sesion_entrenamiento` (
  `id` int(11) NOT NULL,
  `fecha_agenda` datetime NOT NULL,
  `hora_ini` datetime DEFAULT NULL,
  `hora_fin` datetime DEFAULT NULL,
  `JUEGO_id` int(11) NOT NULL,
  `arbitro` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `sesion_entrenamiento`
--

INSERT INTO `sesion_entrenamiento` (`id`, `fecha_agenda`, `hora_ini`, `hora_fin`, `JUEGO_id`, `arbitro`) VALUES
(1, '2025-01-05 00:00:00', '2025-01-05 14:00:00', '2025-01-05 16:00:00', 1, 7),
(2, '2025-01-06 00:00:00', '2025-01-06 10:00:00', '2025-01-06 12:00:00', 2, 3),
(3, '2025-01-07 00:00:00', '2025-01-07 09:00:00', '2025-01-07 11:00:00', 3, 7),
(4, '2025-01-08 00:00:00', '2025-01-08 13:00:00', '2025-01-08 15:00:00', 4, 9),
(5, '2025-01-09 00:00:00', '2025-01-09 15:00:00', '2025-01-09 17:00:00', 5, 7),
(6, '2025-01-10 00:00:00', '2025-01-10 08:00:00', '2025-01-10 10:00:00', 6, 3),
(7, '2025-01-11 00:00:00', '2025-01-11 14:00:00', '2025-01-11 16:00:00', 7, 9),
(8, '2025-01-12 00:00:00', '2025-01-12 09:00:00', '2025-01-12 11:00:00', 8, 12),
(9, '2025-01-13 00:00:00', '2025-01-13 11:00:00', '2025-01-13 13:00:00', 9, 7),
(10, '2025-01-14 00:00:00', '2025-01-14 16:00:00', '2025-01-14 18:00:00', 10, 3),
(11, '2025-01-15 00:00:00', '2025-01-15 07:00:00', '2025-01-15 09:00:00', 11, 7),
(12, '2025-01-16 00:00:00', '2025-01-16 17:00:00', '2025-01-16 19:00:00', 12, 9),
(13, '2025-01-17 00:00:00', '2025-01-17 10:00:00', '2025-01-17 12:00:00', 13, 12),
(14, '2025-01-18 00:00:00', '2025-01-18 14:00:00', '2025-01-18 16:00:00', 14, 7),
(15, '2025-01-19 00:00:00', '2025-01-19 12:00:00', '2025-01-19 14:00:00', 15, 3),
(16, '2025-01-20 00:00:00', '2025-01-20 18:00:00', '2025-01-20 20:00:00', 16, 7),
(17, '2025-01-21 00:00:00', '2025-01-21 15:00:00', '2025-01-21 17:00:00', 17, 12),
(18, '2025-01-22 00:00:00', '2025-01-22 11:00:00', '2025-01-22 13:00:00', 18, 9),
(19, '2025-01-23 00:00:00', '2025-01-23 09:00:00', '2025-01-23 11:00:00', 19, 7),
(20, '2025-01-24 00:00:00', '2025-01-24 13:00:00', '2025-01-24 15:00:00', 20, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `telefono`
--

CREATE TABLE `telefono` (
  `id` int(11) NOT NULL,
  `numero` varchar(45) NOT NULL,
  `tipo` varchar(45) NOT NULL,
  `USUARIO_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `telefono`
--

INSERT INTO `telefono` (`id`, `numero`, `tipo`, `USUARIO_id`) VALUES
(1, '3001234567', 'Móvil', 1),
(2, '3129876543', 'Móvil', 2),
(3, '3045566778', 'Móvil', 3),
(4, '3151122334', 'Móvil', 4),
(5, '3004433221', 'Móvil', 5),
(6, '3159988776', 'Móvil', 6),
(7, '3026677889', 'Móvil', 7),
(8, '3114455667', 'Móvil', 8),
(9, '3105566443', 'Móvil', 9),
(10, '3237766554', 'Móvil', 10),
(11, '3019897765', 'Móvil', 11),
(12, '3201223434', 'Móvil', 12),
(13, '3123344556', 'Móvil', 13),
(14, '3047788990', 'Móvil', 14),
(15, '3012233445', 'Móvil', 15),
(16, '3005566778', 'Móvil', 16),
(17, '3121122334', 'Móvil', 17),
(18, '3109988776', 'Móvil', 18),
(19, '3145678890', 'Móvil', 19),
(20, '3207788991', 'Móvil', 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_usuario`
--

CREATE TABLE `tipo_usuario` (
  `id` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `descripcion` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `tipo_usuario`
--

INSERT INTO `tipo_usuario` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Jugador', 'Participante activo'),
(2, 'Entrenador', 'Guía de equipo'),
(3, 'Arbitro', 'Supervisa partidas'),
(4, 'Administrador', 'Control del sistema'),
(5, 'Streamer', 'Crea contenido en vivo'),
(6, 'Analista', 'Analiza rendimiento'),
(7, 'Staff', 'Apoyo en eventos'),
(8, 'Invitado', 'Usuario temporal'),
(9, 'Coach', 'Apoyo técnico'),
(10, 'Capitán', 'Líder de equipo'),
(11, 'Subcapitán', 'Soporte de liderazgo'),
(12, 'Jugador Elite', 'Nivel profesional'),
(13, 'Jugador Amateur', 'Competidor casual'),
(14, 'Organizador', 'Maneja torneos'),
(15, 'Comunidad', 'Miembro general'),
(16, 'Moderador', 'Control de chats'),
(17, 'Tecnólogo', 'Apoyo técnico'),
(18, 'Analista Junior', 'Nivel básico'),
(19, 'Creador', 'Contenido digital'),
(20, 'Técnico', 'Revisión de equipos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `tipo_documento` varchar(45) NOT NULL,
  `numero_documento` varchar(45) NOT NULL,
  `primer_nombre` varchar(45) NOT NULL,
  `segundo_nombre` varchar(45) DEFAULT NULL,
  `primer_apellido` varchar(45) NOT NULL,
  `segundo_apellido` varchar(45) DEFAULT NULL,
  `fecha_nacimiento` datetime NOT NULL,
  `sexo` varchar(45) DEFAULT NULL,
  `direccion_domicilio` varchar(45) NOT NULL,
  `nickname` varchar(45) DEFAULT NULL,
  `clave` varchar(45) DEFAULT NULL,
  `acudiente` int(11) DEFAULT NULL,
  `COMUNA_BARRIO_id` int(11) NOT NULL,
  `TIPO_USUARIO_id` int(11) NOT NULL,
  `EQUIPO_JUEGO_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `tipo_documento`, `numero_documento`, `primer_nombre`, `segundo_nombre`, `primer_apellido`, `segundo_apellido`, `fecha_nacimiento`, `sexo`, `direccion_domicilio`, `nickname`, `clave`, `acudiente`, `COMUNA_BARRIO_id`, `TIPO_USUARIO_id`, `EQUIPO_JUEGO_id`) VALUES
(1, 'CC', '1002456789', 'Juan', 'David', 'Hernandez', 'Lopez', '2001-03-12 00:00:00', 'M', 'Cra 25 #34-12', 'JuanHD', '1234', NULL, 1, 1, 1),
(2, 'CC', '1009876543', 'Carlos', 'Andres', 'Lopez', 'Gomez', '1999-11-21 00:00:00', 'M', 'Cll 45 #23-10', 'Carlitros', 'abcd', NULL, 4, 1, 2),
(3, 'CC', '1012457890', 'Maria', 'Alejandra', 'Gonzalez', 'Zapata', '2003-06-18 00:00:00', 'F', 'Cra 12 #22-50', 'MariiG', 'pass', NULL, 7, 12, 3),
(4, 'TI', '990123456', 'Daniel', 'Felipe', 'Torres', 'Soto', '2008-04-01 00:00:00', 'M', 'Cll 30 #21-60', 'D4nix', 'df12', 1, 10, 13, 4),
(5, 'CC', '1033456798', 'Laura', 'Sofia', 'Martinez', 'Restrepo', '2000-12-09 00:00:00', 'F', 'Cra 60 #20-11', 'LauMart', 'la123', NULL, 12, 5, 5),
(6, 'CC', '1029384756', 'Santiago', 'Nicolas', 'Mejia', 'Henao', '1997-01-14 00:00:00', 'M', 'Cll 50 #45-77', 'SantiMJ', 'qwerty', NULL, 14, 17, 6),
(7, 'CC', '1098765432', 'Valentina', 'Isabel', 'Arango', 'Patiño', '2002-09-29 00:00:00', 'F', 'Cra 70 #12-20', 'ValeA', 'asdf', NULL, 6, 3, 7),
(8, 'CC', '1001122334', 'Jorge', 'Mario', 'Ramirez', 'Tobon', '2001-05-05 00:00:00', 'M', 'Cra 78 #23-45', 'JOR', 'mmm', NULL, 8, 2, 8),
(9, 'CC', '1045678901', 'Diana', 'Carolina', 'Montoya', 'Cano', '1998-03-07 00:00:00', 'F', 'Cll 36 #17-22', 'Dianita', '123', NULL, 16, 6, 9),
(10, 'CC', '1034987654', 'Felipe', 'Jose', 'Zapata', 'Arroyave', '1996-11-30 00:00:00', 'M', 'Cra 26 #55-60', 'PipeZA', 'pip3', NULL, 11, 10, 10),
(11, 'CC', '1011121314', 'Camila', 'Andrea', 'Bedoya', 'Guerra', '2003-02-14 00:00:00', 'F', 'Cll 12 #66-40', 'Camibg', 'cam1', NULL, 15, 1, 11),
(12, 'CC', '1009988776', 'Oscar', 'Mauricio', 'Acevedo', 'Jaramillo', '1995-01-19 00:00:00', 'M', 'Cra 22 #22-33', 'Ozcar', 'zzz', NULL, 18, 7, 12),
(13, 'CC', '1003344556', 'Paula', 'Andrea', 'Cortes', 'Moreno', '2000-02-02 00:00:00', 'F', 'Cll 21 #33-90', 'PauC', 'p333', NULL, 2, 4, 13),
(14, 'CC', '1015566778', 'Andres', 'Felipe', 'Gaviria', 'Rendon', '1999-09-10 00:00:00', 'M', 'Cra 10 #15-18', 'Andro', '111', NULL, 5, 9, 14),
(15, 'CC', '1022233445', 'Sara', 'Daniela', 'Ortiz', 'Villa', '2002-12-22 00:00:00', 'F', 'Cll 98 #22-21', 'Saritax', '555', NULL, 19, 5, 15),
(16, 'CC', '1010101010', 'Kevin', 'Alexander', 'Padilla', 'Hoyos', '1997-07-17 00:00:00', 'M', 'Cra 40 #30-87', 'KevX', '000', NULL, 20, 14, 16),
(17, 'CC', '1099112233', 'Esteban', 'Manuel', 'Quintero', 'Serna', '2001-09-12 00:00:00', 'M', 'Cll 33 #45-60', 'Estbz', 'e555', NULL, 9, 3, 17),
(18, 'CC', '1032211223', 'Lucia', 'Marcela', 'Vallejo', 'Diaz', '1998-04-03 00:00:00', 'F', 'Cra 44 #66-70', 'LuVal', 'lulu', NULL, 3, 5, 18),
(19, 'CC', '1005544332', 'Miguel', 'Angel', 'Herrera', 'Carvajal', '1996-10-10 00:00:00', 'M', 'Cll 80 #79-90', 'Migzzz', 'abcd', NULL, 13, 7, 19),
(20, 'CC', '1007788990', 'Julieta', 'Maria', 'Rios', 'Henao', '2004-08-25 00:00:00', 'F', 'Cra 99 #22-10', 'JuliRH', 'xxxx', NULL, 4, 1, 20);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `comuna_barrio`
--
ALTER TABLE `comuna_barrio`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `consola`
--
ALTER TABLE `consola`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `control`
--
ALTER TABLE `control`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_CONTROL_CONSOLA1` (`CONSOLA_id`);

--
-- Indices de la tabla `equipo_juego`
--
ALTER TABLE `equipo_juego`
  ADD PRIMARY KEY (`id`,`JUEGO_id`),
  ADD KEY `fk_EQUIPO_JUEGO_JUEGO1` (`JUEGO_id`);

--
-- Indices de la tabla `juego`
--
ALTER TABLE `juego`
  ADD PRIMARY KEY (`id`,`PLATAFORMA_id`),
  ADD KEY `fk_JUEGO_PLATAFORMA1` (`PLATAFORMA_id`);

--
-- Indices de la tabla `logro_trofeo`
--
ALTER TABLE `logro_trofeo`
  ADD PRIMARY KEY (`id`,`JUEGO_id`),
  ADD KEY `fk_LOGRO_TROFEO_JUEGO1` (`JUEGO_id`);

--
-- Indices de la tabla `plataforma`
--
ALTER TABLE `plataforma`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sesion_entrenamiento`
--
ALTER TABLE `sesion_entrenamiento`
  ADD PRIMARY KEY (`id`,`JUEGO_id`,`arbitro`),
  ADD KEY `fk_SESION_ENTRENAMIENTO_JUEGO1` (`JUEGO_id`),
  ADD KEY `fk_SESION_ENTRENAMIENTO_USUARIO1` (`arbitro`);

--
-- Indices de la tabla `telefono`
--
ALTER TABLE `telefono`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_TELEFONO_USUARIO` (`USUARIO_id`);

--
-- Indices de la tabla `tipo_usuario`
--
ALTER TABLE `tipo_usuario`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_USUARIO_COMUNA_BARRIO1` (`COMUNA_BARRIO_id`),
  ADD KEY `fk_USUARIO_TIPO_USUARIO1` (`TIPO_USUARIO_id`),
  ADD KEY `fk_USUARIO_EQUIPO_JUEGO1` (`EQUIPO_JUEGO_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `comuna_barrio`
--
ALTER TABLE `comuna_barrio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `consola`
--
ALTER TABLE `consola`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `control`
--
ALTER TABLE `control`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `equipo_juego`
--
ALTER TABLE `equipo_juego`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `juego`
--
ALTER TABLE `juego`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `logro_trofeo`
--
ALTER TABLE `logro_trofeo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `plataforma`
--
ALTER TABLE `plataforma`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `sesion_entrenamiento`
--
ALTER TABLE `sesion_entrenamiento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `telefono`
--
ALTER TABLE `telefono`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `tipo_usuario`
--
ALTER TABLE `tipo_usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `control`
--
ALTER TABLE `control`
  ADD CONSTRAINT `fk_CONTROL_CONSOLA1` FOREIGN KEY (`CONSOLA_id`) REFERENCES `consola` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `equipo_juego`
--
ALTER TABLE `equipo_juego`
  ADD CONSTRAINT `fk_EQUIPO_JUEGO_JUEGO1` FOREIGN KEY (`JUEGO_id`) REFERENCES `juego` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `juego`
--
ALTER TABLE `juego`
  ADD CONSTRAINT `fk_JUEGO_PLATAFORMA1` FOREIGN KEY (`PLATAFORMA_id`) REFERENCES `plataforma` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `logro_trofeo`
--
ALTER TABLE `logro_trofeo`
  ADD CONSTRAINT `fk_LOGRO_TROFEO_JUEGO1` FOREIGN KEY (`JUEGO_id`) REFERENCES `juego` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `sesion_entrenamiento`
--
ALTER TABLE `sesion_entrenamiento`
  ADD CONSTRAINT `fk_SESION_ENTRENAMIENTO_JUEGO1` FOREIGN KEY (`JUEGO_id`) REFERENCES `juego` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_SESION_ENTRENAMIENTO_USUARIO1` FOREIGN KEY (`arbitro`) REFERENCES `usuario` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `telefono`
--
ALTER TABLE `telefono`
  ADD CONSTRAINT `fk_TELEFONO_USUARIO` FOREIGN KEY (`USUARIO_id`) REFERENCES `usuario` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `fk_USUARIO_COMUNA_BARRIO1` FOREIGN KEY (`COMUNA_BARRIO_id`) REFERENCES `comuna_barrio` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_USUARIO_EQUIPO_JUEGO1` FOREIGN KEY (`EQUIPO_JUEGO_id`) REFERENCES `equipo_juego` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_USUARIO_TIPO_USUARIO1` FOREIGN KEY (`TIPO_USUARIO_id`) REFERENCES `tipo_usuario` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
