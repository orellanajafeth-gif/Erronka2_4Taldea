-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 15-12-2026 a las 20:19:29
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `streaming`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `denboraldiak`
--

CREATE TABLE `denboraldiak` (
  `ID_DENBORALDIA` int(11) NOT NULL,
  `Zenbakia` int(11) NOT NULL,
  `ID_EDUKIAK` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `denboraldiak`
--

INSERT INTO `denboraldiak` (`ID_DENBORALDIA`, `Zenbakia`, `ID_EDUKIAK`) VALUES
(1, 1, 41),
(2, 2, 41),
(3, 3, 41),
(4, 1, 42),
(5, 2, 42),
(6, 3, 42),
(7, 1, 43),
(8, 2, 43),
(9, 3, 43),
(10, 1, 44),
(11, 2, 44),
(12, 3, 44),
(13, 1, 45),
(14, 2, 45),
(15, 1, 46),
(16, 2, 46),
(17, 3, 46),
(18, 1, 47),
(19, 2, 47),
(20, 3, 47),
(21, 1, 48),
(22, 2, 48),
(23, 1, 49),
(24, 2, 49),
(25, 1, 50),
(26, 2, 50),
(27, 3, 50),
(28, 1, 51),
(29, 2, 51),
(30, 1, 52),
(31, 2, 52),
(32, 3, 52),
(33, 1, 53),
(34, 2, 53),
(35, 3, 53),
(36, 1, 54),
(37, 2, 54),
(38, 3, 54),
(39, 1, 55),
(40, 2, 55),
(41, 1, 56),
(42, 2, 56),
(43, 1, 57),
(44, 2, 57),
(45, 1, 58),
(46, 2, 58),
(47, 3, 58),
(48, 1, 59),
(49, 2, 59),
(50, 1, 60),
(51, 2, 60),
(52, 3, 60);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `doku`
--

CREATE TABLE `doku` (
  `ID_EDUKIAK` int(11) NOT NULL,
  `Iraupena_min` int(11) DEFAULT NULL,
  `Gaia` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `doku`
--

INSERT INTO `doku` (`ID_EDUKIAK`, `Iraupena_min`, `Gaia`) VALUES
(26, 80, 'Kultura'),
(27, 92, 'Natura'),
(28, 116, 'Teknologia'),
(29, 69, 'Kultura'),
(30, 46, 'Natura'),
(31, 64, 'Gastronomia'),
(32, 73, 'Zientzia'),
(33, 71, 'Kultura'),
(34, 66, 'Teknologia'),
(35, 84, 'Natura'),
(36, 117, 'Zientzia'),
(37, 111, 'Teknologia'),
(38, 120, 'Kultura'),
(39, 62, 'Natura'),
(40, 48, 'Gastronomia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `edukiak`
--

CREATE TABLE `edukiak` (
  `ID_EDUKIAK` int(11) NOT NULL,
  `Izenburua` varchar(150) NOT NULL,
  `Deskribapena` text DEFAULT NULL,
  `Urtea` year(4) DEFAULT NULL,
  `Adin_sailkapena` varchar(20) DEFAULT NULL,
  `Mota` enum('PELIKULA','DOKU','SERIEA') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `edukiak`
--

INSERT INTO `edukiak` (`ID_EDUKIAK`, `Izenburua`, `Deskribapena`, `Urtea`, `Adin_sailkapena`, `Mota`) VALUES
(1, 'Itsasoaren Isiltasuna', 'Thriller ambientado en una ciudad costera', '2017', '+0', 'PELIKULA'),
(2, 'La ultima frontera', 'Comedia romantica con final inesperado', '1996', '+18', 'PELIKULA'),
(3, 'Gau Beltza', 'Misterio con un secreto del pasado', '2003', '+16', 'PELIKULA'),
(4, 'El camino del norte', 'Historia de aventuras en la montana', '2019', '+12', 'PELIKULA'),
(5, 'Mendiko Ahotsa', 'Thriller ambientado en una ciudad costera', '2021', '+16', 'PELIKULA'),
(6, 'Sombras en Bilbao', 'Thriller ambientado en una ciudad costera', '2006', '+7', 'PELIKULA'),
(7, 'Azken Trena', 'Drama sobre una familia en tiempos dificiles', '2020', '+18', 'PELIKULA'),
(8, 'Los hijos del viento', 'Thriller ambientado en una ciudad costera', '2009', '+12', 'PELIKULA'),
(9, 'Euria Eta Hautsa', 'Drama sobre una familia en tiempos dificiles', '2012', '+0', 'PELIKULA'),
(10, 'La casa del acantilado', 'Historia de aventuras en la montana', '2021', '+18', 'PELIKULA'),
(11, 'Kale Ilunak', 'Comedia romantica con final inesperado', '2003', '+12', 'PELIKULA'),
(12, 'El ladron de relojes', 'Drama sobre una familia en tiempos dificiles', '2006', '+18', 'PELIKULA'),
(13, 'Hiri Galdua', 'Drama sobre una familia en tiempos dificiles', '2011', '+18', 'PELIKULA'),
(14, 'Noche en el puerto', 'Misterio con un secreto del pasado', '2015', '+12', 'PELIKULA'),
(15, 'Bihotz Hotza', 'Drama sobre una familia en tiempos dificiles', '2010', '+0', 'PELIKULA'),
(16, 'El ultimo verano', 'Drama sobre una familia en tiempos dificiles', '2009', '+16', 'PELIKULA'),
(17, 'Lurraren Oihua', 'Thriller ambientado en una ciudad costera', '2020', '+18', 'PELIKULA'),
(18, 'Tormenta de papel', 'Thriller ambientado en una ciudad costera', '2012', '+12', 'PELIKULA'),
(19, 'Argi Faltsua', 'Thriller ambientado en una ciudad costera', '2018', '+12', 'PELIKULA'),
(20, 'El jardin de cristal', 'Historia de aventuras en la montana', '2024', '+12', 'PELIKULA'),
(21, 'Ihesaldia', 'Historia de aventuras en la montana', '2014', '+18', 'PELIKULA'),
(22, 'La isla sin nombre', 'Thriller ambientado en una ciudad costera', '2021', '+7', 'PELIKULA'),
(23, 'Ispiluaren Atzean', 'Historia de aventuras en la montana', '1995', '+7', 'PELIKULA'),
(24, 'El tren de medianoche', 'Misterio con un secreto del pasado', '2021', '+12', 'PELIKULA'),
(25, 'Azken Eguna', 'Thriller ambientado en una ciudad costera', '2000', '+0', 'PELIKULA'),
(26, 'Euskal Kostaldea', 'Reportaje sobre ciencia y tecnologia', '2011', '+7', 'DOKU'),
(27, 'La vida en el Pirineo', 'Documental sobre la historia y la cultura local', '1996', '+0', 'DOKU'),
(28, 'Arrantzaleen Historia', 'Recorrido por la naturaleza y sus habitantes', '2014', '+12', 'DOKU'),
(29, 'El misterio de los oceanos', 'Documental sobre la historia y la cultura local', '2020', '+12', 'DOKU'),
(30, 'Mendien Basoak', 'Recorrido por la naturaleza y sus habitantes', '2001', '+7', 'DOKU'),
(31, 'Cocina de mercado', 'Recorrido por la naturaleza y sus habitantes', '2019', '+0', 'DOKU'),
(32, 'Pilota Tradizioa', 'Reportaje sobre ciencia y tecnologia', '2014', '+7', 'DOKU'),
(33, 'El universo explicado', 'Recorrido por la naturaleza y sus habitantes', '2005', '+0', 'DOKU'),
(34, 'Txakolinaren Bidea', 'Reportaje sobre ciencia y tecnologia', '2013', '+7', 'DOKU'),
(35, 'Aves del Cantabrico', 'Recorrido por la naturaleza y sus habitantes', '2019', '+7', 'DOKU'),
(36, 'Industria y memoria', 'Documental sobre la historia y la cultura local', '2025', '+0', 'DOKU'),
(37, 'Euskara Bizirik', 'Reportaje sobre ciencia y tecnologia', '2005', '+7', 'DOKU'),
(38, 'Los ultimos pastores', 'Documental sobre la historia y la cultura local', '2006', '+12', 'DOKU'),
(39, 'Robotak Gure Bizitzan', 'Recorrido por la naturaleza y sus habitantes', '2005', '+7', 'DOKU'),
(40, 'Ciudades del futuro', 'Documental sobre la historia y la cultura local', '1995', '+0', 'DOKU'),
(41, 'Etxe Zaharra', 'Serie de drama con personajes cotidianos', '2018', '+12', 'SERIEA'),
(42, 'Los vigilantes del faro', 'Serie policiaca con casos semanales', '2004', '+12', 'SERIEA'),
(43, 'Komisaria', 'Serie policiaca con casos semanales', '2003', '+18', 'SERIEA'),
(44, 'Hospital Central Norte', 'Comedia de situacion en un barrio', '2026', '+0', 'SERIEA'),
(45, 'Aita-Semeak', 'Serie de drama con personajes cotidianos', '2019', '+0', 'SERIEA'),
(46, 'La familia Olano', 'Comedia de situacion en un barrio', '2002', '+12', 'SERIEA'),
(47, 'Zientzialariak', 'Serie coral sobre un lugar de trabajo', '2026', '+12', 'SERIEA'),
(48, 'Detectives del Cantabrico', 'Serie policiaca con casos semanales', '2017', '+0', 'SERIEA'),
(49, 'Ikastola', 'Comedia de situacion en un barrio', '2000', '+16', 'SERIEA'),
(50, 'Bizilagunak', 'Serie de drama con personajes cotidianos', '2026', '+0', 'SERIEA'),
(51, 'El bar de la esquina', 'Comedia de situacion en un barrio', '2009', '+12', 'SERIEA'),
(52, 'Lapurren Hiria', 'Comedia de situacion en un barrio', '2022', '+7', 'SERIEA'),
(53, 'Codigo Rojo', 'Comedia de situacion en un barrio', '2015', '+18', 'SERIEA'),
(54, 'Mendiko Poliziak', 'Serie coral sobre un lugar de trabajo', '2015', '+16', 'SERIEA'),
(55, 'Los viernes de Ane', 'Serie policiaca con casos semanales', '2024', '+7', 'SERIEA'),
(56, 'Gaueko Albistegia', 'Comedia de situacion en un barrio', '2017', '+7', 'SERIEA'),
(57, 'Itsas Bidaia', 'Serie coral sobre un lugar de trabajo', '2008', '+16', 'SERIEA'),
(58, 'La residencia', 'Serie coral sobre un lugar de trabajo', '2003', '+7', 'SERIEA'),
(59, 'Ertzainak', 'Comedia de situacion en un barrio', '2016', '+16', 'SERIEA'),
(60, 'Mundu Berria', 'Comedia de situacion en un barrio', '2012', '+0', 'SERIEA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `erabiltzailea`
--

CREATE TABLE `erabiltzailea` (
  `NAN` varchar(15) NOT NULL,
  `Izena` varchar(50) NOT NULL,
  `Abizena` varchar(80) NOT NULL,
  `Emaila` varchar(100) NOT NULL,
  `Pasahitza` varchar(255) NOT NULL,
  `ID_PLANA` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `erabiltzailea`
--

INSERT INTO `erabiltzailea` (`NAN`, `Izena`, `Abizena`, `Emaila`, `Pasahitza`, `ID_PLANA`) VALUES
('11245123D', 'Irati', 'Agirre', 'irati.agirre35@gmail.com', 'pass9638', 3),
('13405927D', 'Eneko', 'Garmendia', 'eneko.garmendia12@gmail.com', 'pass3217', 3),
('14443850B', 'Markel', 'Mendizabal', 'markel.mendizabal36@gmail.com', 'pass2549', 1),
('14512393Z', 'Markel', 'Garmendia', 'markel.garmendia48@gmail.com', 'pass2741', 3),
('16561596D', 'Amaia', 'Etxeberria', 'amaia.etxeberria15@gmail.com', 'pass2738', 2),
('18629549D', 'Asier', 'Aranburu', 'asier.aranburu60@gmail.com', 'pass1944', 3),
('23203533Y', 'Peru', 'Mendizabal', 'peru.mendizabal52@gmail.com', 'pass7791', 1),
('23767568N', 'Izaro', 'Urrutia', 'izaro.urrutia16@gmail.com', 'pass1841', 2),
('25629378H', 'Ane', 'Ibarra', 'ane.ibarra2@gmail.com', 'pass7738', 1),
('26376341X', 'Benat', 'Lasa', 'benat.lasa22@gmail.com', 'pass8517', 3),
('27313932Y', 'Markel', 'Zubizarreta', 'markel.zubizarreta14@gmail.com', 'pass9520', 1),
('29114289S', 'Asier', 'Elorza', 'asier.elorza19@gmail.com', 'pass6341', 1),
('30111687H', 'Leire', 'Etxeberria', 'leire.etxeberria37@gmail.com', 'pass2525', 2),
('34568398L', 'Oihane', 'Otxoa', 'oihane.otxoa57@gmail.com', 'pass4532', 3),
('36821744D', 'Julen', 'Zabala', 'julen.zabala41@gmail.com', 'pass9820', 1),
('37183296R', 'Jon', 'Mendizabal', 'jon.mendizabal32@gmail.com', 'pass8600', 2),
('40135217X', 'Asier', 'Ugarte', 'asier.ugarte13@gmail.com', 'pass7750', 2),
('40726097C', 'Itziar', 'Ugarte', 'itziar.ugarte21@gmail.com', 'pass4391', 2),
('43689519F', 'Ainhoa', 'Bengoetxea', 'ainhoa.bengoetxea25@gmail.com', 'pass1789', 2),
('44714533A', 'Julen', 'Aranburu', 'julen.aranburu7@gmail.com', 'pass3535', 1),
('44739729Z', 'Ander', 'Zabala', 'ander.zabala55@gmail.com', 'pass6739', 2),
('44911442D', 'Ane', 'Otxoa', 'ane.otxoa42@gmail.com', 'pass5595', 3),
('46109392G', 'Jon', 'Lasa', 'jon.lasa34@gmail.com', 'pass9508', 2),
('48932423S', 'Oihane', 'Mendizabal', 'oihane.mendizabal49@gmail.com', 'pass2047', 2),
('49510228Z', 'Lide', 'Larranaga', 'lide.larranaga33@gmail.com', 'pass5713', 2),
('51289034T', 'Julen', 'Etxeberria', 'julen.etxeberria27@gmail.com', 'pass3115', 3),
('52500997R', 'Haritz', 'Lasa', 'haritz.lasa50@gmail.com', 'pass3644', 2),
('58309773N', 'Peru', 'Garmendia', 'peru.garmendia40@gmail.com', 'pass6762', 3),
('63438575K', 'Benat', 'Goikoetxea', 'benat.goikoetxea6@gmail.com', 'pass9953', 2),
('63948553C', 'Eneko', 'Bengoetxea', 'eneko.bengoetxea30@gmail.com', 'pass7784', 1),
('63966306V', 'Peru', 'Ibarra', 'peru.ibarra26@gmail.com', 'pass8927', 3),
('66366902B', 'Oihane', 'Zabala', 'oihane.zabala8@gmail.com', 'pass9060', 3),
('67102035H', 'Irati', 'Etxeberria', 'irati.etxeberria3@gmail.com', 'pass2510', 1),
('67146759F', 'Irati', 'Larranaga', 'irati.larranaga58@gmail.com', 'pass2956', 3),
('67634371L', 'Ainhoa', 'Aranburu', 'ainhoa.aranburu17@gmail.com', 'pass1422', 1),
('68125246M', 'Amaia', 'Arrieta', 'amaia.arrieta31@gmail.com', 'pass4067', 2),
('68281295E', 'Julen', 'Goikoetxea', 'julen.goikoetxea47@gmail.com', 'pass6836', 3),
('68847902R', 'Iker', 'Agirre', 'iker.agirre53@gmail.com', 'pass4853', 1),
('70789987N', 'Lide', 'Elorza', 'lide.elorza56@gmail.com', 'pass1622', 2),
('71310167R', 'Leire', 'Urrutia', 'leire.urrutia23@gmail.com', 'pass9967', 2),
('71425491A', 'Nerea', 'Urrutia', 'nerea.urrutia51@gmail.com', 'pass1227', 2),
('71502247P', 'Ainhoa', 'Lasa', 'ainhoa.lasa38@gmail.com', 'pass7684', 3),
('72633522M', 'Asier', 'Zabala', 'asier.zabala44@gmail.com', 'pass5392', 3),
('73002611J', 'Iker', 'Ibarra', 'iker.ibarra24@gmail.com', 'pass3840', 1),
('73087744T', 'Naiara', 'Azkue', 'naiara.azkue18@gmail.com', 'pass6370', 3),
('74275917Q', 'Jon', 'Garmendia', 'jon.garmendia29@gmail.com', 'pass7389', 2),
('74309920W', 'Xabier', 'Ugarte', 'xabier.ugarte59@gmail.com', 'pass5121', 2),
('74315788M', 'Koldo', 'Zubizarreta', 'koldo.zubizarreta9@gmail.com', 'pass9942', 1),
('74708126D', 'Gorka', 'Elorza', 'gorka.elorza20@gmail.com', 'pass3797', 1),
('75171986M', 'Lide', 'Zabala', 'lide.zabala43@gmail.com', 'pass4513', 3),
('75701930Y', 'Markel', 'Garmendia', 'markel.garmendia39@gmail.com', 'pass1445', 2),
('75905026N', 'Benat', 'Ibarra', 'benat.ibarra5@gmail.com', 'pass5060', 1),
('76727300J', 'Ane', 'Larranaga', 'ane.larranaga46@gmail.com', 'pass3806', 1),
('76901508L', 'Ainhoa', 'Mendizabal', 'ainhoa.mendizabal1@gmail.com', 'pass9166', 2),
('77363825J', 'Naiara', 'Ibarra', 'naiara.ibarra28@gmail.com', 'pass9468', 1),
('77962320W', 'Irati', 'Zabala', 'irati.zabala4@gmail.com', 'pass9955', 1),
('78621065G', 'Ander', 'Zubizarreta', 'ander.zubizarreta45@gmail.com', 'pass2662', 2),
('78846905F', 'Gorka', 'Zabala', 'gorka.zabala10@gmail.com', 'pass3149', 3),
('79145394W', 'Asier', 'Agirre', 'asier.agirre54@gmail.com', 'pass2537', 3),
('79523069V', 'Izaro', 'Ugarte', 'izaro.ugarte11@gmail.com', 'pass5762', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `harpidetza`
--

CREATE TABLE `harpidetza` (
  `ID_HARPIDETZA` int(11) NOT NULL,
  `Hasiera_data` date NOT NULL,
  `Amaiera_data` date DEFAULT NULL,
  `ID_PLANA` int(11) NOT NULL,
  `NAN` varchar(15) DEFAULT NULL,
  `Prezioa` decimal(6,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `harpidetza`
--

INSERT INTO `harpidetza` (`ID_HARPIDETZA`, `Hasiera_data`, `Amaiera_data`, `ID_PLANA`, `NAN`, `Prezioa`) VALUES
(1, '2024-05-01', NULL, 3, '11245123D', 17.99),
(2, '2025-10-24', '2025-11-23', 1, '14443850B', 5.99),
(3, '2025-09-07', '2026-09-07', 3, '13405927D', 0.00),
(4, '2025-07-14', '2026-07-14', 3, '18629549D', 0.00),
(5, '2025-03-27', NULL, 3, '18629549D', 0.00),
(6, '2024-03-23', NULL, 1, '23203533Y', 0.00),
(7, '2025-04-05', NULL, 3, '26376341X', 0.00),
(8, '2025-05-17', '2025-08-15', 2, '16561596D', 0.00),
(9, '2024-09-14', NULL, 2, '43689519F', 0.00),
(10, '2026-04-04', NULL, 3, '34568398L', 0.00),
(11, '2025-06-09', '2025-12-06', 1, '25629378H', 0.00),
(12, '2025-07-24', '2026-01-20', 2, '30111687H', 0.00),
(13, '2024-05-24', '2024-11-20', 1, '14443850B', 0.00),
(14, '2026-05-18', '2026-11-14', 2, '43689519F', 0.00),
(15, '2025-03-08', NULL, 3, '11245123D', 0.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ikusi`
--

CREATE TABLE `ikusi` (
  `ID_PERFIL` int(11) NOT NULL,
  `ID_EDUKIAK` int(11) NOT NULL,
  `Bistaratzeko` datetime NOT NULL DEFAULT current_timestamp(),
  `Amaiera` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ikusi`
--

INSERT INTO `ikusi` (`ID_PERFIL`, `ID_EDUKIAK`, `Bistaratzeko`, `Amaiera`) VALUES
(2, 27, '2026-11-14 22:07:54', '2026-11-14 23:39:54'),
(2, 27, '2026-11-23 08:30:29', '2026-11-23 10:02:29'),
(3, 3, '2026-09-14 19:28:04', '2026-09-14 21:17:04'),
(3, 29, '2026-10-28 09:04:53', '2026-10-28 10:13:53'),
(3, 42, '2026-10-19 23:45:16', '2026-10-20 00:30:16'),
(4, 22, '2026-10-05 01:59:09', '2026-10-05 03:34:09'),
(5, 14, '2026-09-23 11:09:05', '2026-09-23 13:20:05'),
(5, 34, '2026-11-30 09:01:12', '2026-11-30 10:07:12'),
(7, 19, '2026-09-18 16:30:30', '2026-09-18 18:50:30'),
(10, 57, '2026-10-03 13:03:18', '2026-10-03 13:48:18'),
(11, 17, '2026-10-03 13:12:58', '2026-10-03 14:48:58'),
(12, 16, '2026-09-07 02:32:17', '2026-09-07 05:03:17'),
(12, 29, '2026-10-05 15:43:56', '2026-10-05 16:52:56'),
(13, 8, '2026-10-13 04:54:43', '2026-10-13 06:16:43'),
(13, 15, '2026-11-03 01:29:43', '2026-11-03 02:50:43'),
(13, 42, '2026-09-21 11:34:08', '2026-09-21 12:19:08'),
(13, 57, '2026-09-13 21:04:27', '2026-09-13 21:49:27'),
(14, 16, '2026-10-12 19:23:44', '2026-10-12 21:54:44'),
(15, 9, '2026-09-01 07:01:25', '2026-09-01 09:13:25'),
(15, 52, '2026-09-21 12:24:11', '2026-09-21 13:09:11'),
(16, 6, '2026-11-07 06:29:16', '2026-11-07 09:02:16'),
(17, 1, '2026-10-31 09:45:34', '2026-10-31 11:38:34'),
(17, 29, '2026-11-12 20:20:29', '2026-11-12 21:29:29'),
(18, 19, '2026-10-17 19:18:32', '2026-10-17 21:38:32'),
(19, 27, '2026-10-19 22:39:09', '2026-10-20 00:11:09'),
(20, 20, '2026-12-01 09:59:52', '2026-12-01 12:02:52'),
(20, 25, '2026-09-01 23:20:32', '2026-09-02 01:45:32'),
(21, 39, '2026-12-07 14:20:30', '2026-12-07 15:22:30'),
(22, 7, '2026-09-06 22:46:18', '2026-09-07 00:57:18'),
(22, 16, '2026-10-02 23:02:27', '2026-10-03 01:33:27'),
(22, 30, '2026-11-18 17:18:09', '2026-11-18 18:04:09'),
(22, 42, '2026-09-13 17:17:33', '2026-09-13 18:02:33'),
(22, 52, '2026-09-20 17:03:19', '2026-09-20 17:48:19'),
(23, 32, '2026-11-16 10:17:50', '2026-11-16 11:30:50'),
(25, 42, '2026-12-03 11:46:06', '2026-12-03 12:31:06'),
(25, 56, '2026-12-04 07:35:10', '2026-12-04 08:20:10'),
(26, 33, '2026-11-05 10:57:44', '2026-11-05 12:08:44'),
(27, 14, '2026-10-28 04:18:47', '2026-10-28 06:29:47'),
(27, 40, '2026-10-29 19:31:16', '2026-10-29 20:19:16'),
(28, 38, '2026-09-15 18:05:46', '2026-09-15 20:05:46'),
(30, 25, '2026-09-25 22:36:57', '2026-09-26 01:01:57'),
(31, 8, '2026-11-13 06:04:02', '2026-11-13 07:26:02'),
(31, 10, '2026-11-26 02:12:35', '2026-11-26 03:44:35'),
(31, 21, '2026-12-01 00:09:08', '2026-12-01 01:33:08'),
(32, 12, '2026-12-08 18:34:36', '2026-12-08 20:48:36'),
(32, 13, '2026-09-10 22:12:11', '2026-09-11 00:14:11'),
(32, 20, '2026-10-05 21:10:54', '2026-10-05 23:13:54'),
(32, 26, '2026-10-17 07:10:19', '2026-10-17 08:30:19'),
(32, 36, '2026-11-13 09:11:37', '2026-11-13 11:08:37'),
(32, 39, '2026-10-06 18:50:09', '2026-10-06 19:52:09'),
(32, 43, '2026-12-01 13:10:35', '2026-12-01 13:55:35'),
(33, 29, '2026-11-19 16:47:47', '2026-11-19 17:56:47'),
(34, 23, '2026-11-27 19:11:19', '2026-11-27 21:12:19'),
(34, 49, '2026-10-03 19:35:02', '2026-10-03 20:20:02'),
(36, 14, '2026-09-02 10:02:01', '2026-09-02 12:13:01'),
(37, 40, '2026-09-09 11:12:46', '2026-09-09 12:00:46'),
(39, 3, '2026-10-08 22:35:05', '2026-10-09 00:24:05'),
(39, 11, '2026-11-23 14:19:10', '2026-11-23 16:48:10'),
(40, 48, '2026-09-03 00:51:58', '2026-09-03 01:36:58'),
(40, 48, '2026-09-08 00:31:34', '2026-09-08 01:16:34'),
(40, 58, '2026-09-01 16:01:40', '2026-09-01 16:46:40'),
(42, 12, '2026-12-06 02:45:50', '2026-12-06 04:59:50'),
(43, 42, '2026-11-16 14:59:55', '2026-11-16 15:44:55'),
(44, 39, '2026-10-06 04:04:24', '2026-10-06 05:06:24'),
(44, 43, '2026-09-30 06:13:23', '2026-09-30 06:58:23'),
(45, 5, '2026-09-26 07:12:06', '2026-09-26 09:06:06'),
(45, 41, '2026-09-20 02:52:48', '2026-09-20 03:37:48'),
(46, 39, '2026-10-03 07:17:41', '2026-10-03 08:19:41'),
(46, 56, '2026-09-06 15:47:25', '2026-09-06 16:32:25'),
(46, 57, '2026-11-30 16:16:13', '2026-11-30 17:01:13'),
(48, 2, '2026-09-17 10:10:05', '2026-09-17 12:39:05'),
(49, 6, '2026-12-06 16:56:09', '2026-12-06 19:29:09'),
(50, 18, '2026-11-25 04:51:26', '2026-11-25 07:25:26'),
(50, 34, '2026-10-13 19:50:51', '2026-10-13 20:56:51'),
(50, 40, '2026-11-10 17:19:24', '2026-11-10 18:07:24'),
(51, 8, '2026-11-28 19:28:25', '2026-11-28 20:50:25'),
(52, 15, '2026-11-03 04:37:07', '2026-11-03 05:58:07'),
(52, 18, '2026-10-03 19:12:18', '2026-10-03 21:46:18'),
(53, 15, '2026-10-26 10:50:56', '2026-10-26 12:11:56'),
(54, 3, '2026-12-04 22:41:28', '2026-12-05 00:30:28'),
(54, 16, '2026-11-02 08:52:53', '2026-11-02 11:23:53'),
(54, 26, '2026-09-02 02:53:46', '2026-09-02 04:13:46'),
(54, 43, '2026-11-05 18:02:15', '2026-11-05 18:47:15'),
(55, 49, '2026-09-26 10:13:47', '2026-09-26 10:58:47'),
(56, 33, '2026-10-07 19:10:56', '2026-10-07 20:21:56'),
(56, 56, '2026-09-06 02:33:22', '2026-09-06 03:18:22'),
(57, 13, '2026-09-23 01:57:37', '2026-09-23 03:59:37'),
(57, 38, '2026-09-24 14:10:17', '2026-09-24 16:10:17'),
(57, 47, '2026-10-28 17:58:33', '2026-10-28 18:43:33'),
(57, 52, '2026-09-14 06:05:55', '2026-09-14 06:50:55'),
(58, 36, '2026-09-07 21:47:05', '2026-09-07 23:44:05'),
(59, 38, '2026-09-19 20:27:05', '2026-09-19 22:27:05'),
(59, 41, '2026-11-20 08:47:18', '2026-11-20 09:32:18'),
(60, 6, '2026-09-04 16:16:34', '2026-09-04 18:49:34'),
(60, 55, '2026-09-20 07:57:27', '2026-09-20 08:42:27'),
(61, 19, '2026-10-31 19:22:59', '2026-10-31 21:42:59'),
(61, 38, '2026-11-14 02:28:22', '2026-11-14 04:28:22'),
(61, 53, '2026-10-01 13:03:05', '2026-10-01 13:48:05'),
(61, 56, '2026-09-29 22:19:01', '2026-09-29 23:04:01'),
(61, 60, '2026-10-21 08:37:12', '2026-10-21 09:22:12'),
(62, 8, '2026-09-14 02:39:22', '2026-09-14 04:01:22'),
(62, 34, '2026-09-04 04:11:36', '2026-09-04 05:17:36'),
(64, 14, '2026-11-14 16:55:46', '2026-11-14 19:06:46'),
(64, 44, '2026-09-12 11:46:18', '2026-09-12 12:31:18'),
(64, 53, '2026-09-11 08:02:14', '2026-09-11 08:47:14'),
(65, 23, '2026-11-08 02:29:21', '2026-11-08 04:30:21'),
(66, 22, '2026-10-28 20:31:54', '2026-10-28 22:06:54'),
(66, 23, '2026-09-17 03:50:21', '2026-09-17 05:51:21'),
(66, 41, '2026-09-07 17:32:30', '2026-09-07 18:17:30'),
(66, 56, '2026-10-31 16:54:12', '2026-10-31 17:39:12'),
(67, 8, '2026-11-05 00:48:35', '2026-11-05 02:10:35'),
(67, 21, '2026-10-22 21:44:40', '2026-10-22 23:08:40'),
(67, 38, '2026-10-17 05:06:25', '2026-10-17 07:06:25'),
(67, 50, '2026-10-18 05:25:55', '2026-10-18 06:10:55'),
(68, 8, '2026-11-11 13:16:24', '2026-11-11 14:38:24'),
(68, 18, '2026-11-12 16:04:41', '2026-11-12 18:38:41'),
(69, 26, '2026-11-30 02:30:17', '2026-11-30 03:50:17'),
(69, 56, '2026-10-20 12:08:41', '2026-10-20 12:53:41'),
(70, 23, '2026-10-15 07:56:02', '2026-10-15 09:57:02'),
(70, 35, '2026-11-13 09:46:40', '2026-11-13 11:10:40');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `kapituloak`
--

CREATE TABLE `kapituloak` (
  `ID_KAPITULUAK` int(11) NOT NULL,
  `Izena` varchar(150) NOT NULL,
  `ID_DENBORALDIA` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `kapituloak`
--

INSERT INTO `kapituloak` (`ID_KAPITULUAK`, `Izena`, `ID_DENBORALDIA`) VALUES
(1, '1. kapitulua: Hasiera', 1),
(2, '2. kapitulua: Itzulera', 1),
(3, '3. kapitulua: Erabakia', 1),
(4, '4. kapitulua: Erabakia', 1),
(5, '1. kapitulua: Gezurra', 2),
(6, '2. kapitulua: Etxera bueltan', 2),
(7, '3. kapitulua: Ikaskuntza', 2),
(8, '4. kapitulua: Ikaskuntza', 2),
(9, '1. kapitulua: Ikaskuntza', 3),
(10, '2. kapitulua: Ikaskuntza', 3),
(11, '3. kapitulua: Ezustekoa', 3),
(12, '4. kapitulua: Etxera bueltan', 3),
(13, '1. kapitulua: Etxera bueltan', 4),
(14, '2. kapitulua: Ikaskuntza', 4),
(15, '3. kapitulua: Azken deia', 4),
(16, '4. kapitulua: Hasiera', 4),
(17, '1. kapitulua: Etxera bueltan', 5),
(18, '2. kapitulua: Itzulera', 5),
(19, '3. kapitulua: Hasiera', 5),
(20, '4. kapitulua: Etxera bueltan', 5),
(21, '1. kapitulua: Ikaskuntza', 6),
(22, '2. kapitulua: Azken deia', 6),
(23, '3. kapitulua: Etxera bueltan', 6),
(24, '4. kapitulua: Gezurra', 6),
(25, '1. kapitulua: Azken deia', 7),
(26, '2. kapitulua: Erabakia', 7),
(27, '3. kapitulua: Bidea', 7),
(28, '4. kapitulua: Azken deia', 7),
(29, '1. kapitulua: Gezurra', 8),
(30, '2. kapitulua: Ezustekoa', 8),
(31, '3. kapitulua: Hasiera', 8),
(32, '4. kapitulua: Bidea', 8),
(33, '1. kapitulua: Sekretua', 9),
(34, '2. kapitulua: Erabakia', 9),
(35, '3. kapitulua: Erabakia', 9),
(36, '4. kapitulua: Azken deia', 9),
(37, '1. kapitulua: Ezustekoa', 10),
(38, '2. kapitulua: Sekretua', 10),
(39, '3. kapitulua: Erabakia', 10),
(40, '4. kapitulua: Erabakia', 10),
(41, '1. kapitulua: Ezustekoa', 11),
(42, '2. kapitulua: Ikaskuntza', 11),
(43, '3. kapitulua: Etxera bueltan', 11),
(44, '4. kapitulua: Ikaskuntza', 11),
(45, '1. kapitulua: Ikaskuntza', 12),
(46, '2. kapitulua: Ikaskuntza', 12),
(47, '3. kapitulua: Itzulera', 12),
(48, '4. kapitulua: Sekretua', 12),
(49, '1. kapitulua: Azken deia', 13),
(50, '2. kapitulua: Erabakia', 13),
(51, '3. kapitulua: Erabakia', 13),
(52, '4. kapitulua: Bidea', 13),
(53, '1. kapitulua: Sekretua', 14),
(54, '2. kapitulua: Ezustekoa', 14),
(55, '3. kapitulua: Gezurra', 14),
(56, '4. kapitulua: Hasiera', 14),
(57, '1. kapitulua: Gezurra', 15),
(58, '2. kapitulua: Gezurra', 15),
(59, '3. kapitulua: Bidea', 15),
(60, '4. kapitulua: Erabakia', 15),
(61, '1. kapitulua: Erabakia', 16),
(62, '2. kapitulua: Itzulera', 16),
(63, '3. kapitulua: Erabakia', 16),
(64, '4. kapitulua: Gezurra', 16),
(65, '1. kapitulua: Azken deia', 17),
(66, '2. kapitulua: Etxera bueltan', 17),
(67, '3. kapitulua: Itzulera', 17),
(68, '4. kapitulua: Erabakia', 17),
(69, '1. kapitulua: Ikaskuntza', 18),
(70, '2. kapitulua: Bidea', 18),
(71, '3. kapitulua: Erabakia', 18),
(72, '4. kapitulua: Ezustekoa', 18),
(73, '1. kapitulua: Erabakia', 19),
(74, '2. kapitulua: Gezurra', 19),
(75, '3. kapitulua: Itzulera', 19),
(76, '4. kapitulua: Ezustekoa', 19),
(77, '1. kapitulua: Erabakia', 20),
(78, '2. kapitulua: Itzulera', 20),
(79, '3. kapitulua: Itzulera', 20),
(80, '4. kapitulua: Itzulera', 20),
(81, '1. kapitulua: Hasiera', 21),
(82, '2. kapitulua: Azken deia', 21),
(83, '3. kapitulua: Azken deia', 21),
(84, '4. kapitulua: Itzulera', 21),
(85, '1. kapitulua: Itzulera', 22),
(86, '2. kapitulua: Azken deia', 22),
(87, '3. kapitulua: Erabakia', 22),
(88, '4. kapitulua: Ikaskuntza', 22),
(89, '1. kapitulua: Etxera bueltan', 23),
(90, '2. kapitulua: Itzulera', 23),
(91, '3. kapitulua: Itzulera', 23),
(92, '4. kapitulua: Hasiera', 23),
(93, '1. kapitulua: Itzulera', 24),
(94, '2. kapitulua: Itzulera', 24),
(95, '3. kapitulua: Bidea', 24),
(96, '4. kapitulua: Ezustekoa', 24),
(97, '1. kapitulua: Erabakia', 25),
(98, '2. kapitulua: Hasiera', 25),
(99, '3. kapitulua: Azken deia', 25),
(100, '4. kapitulua: Gezurra', 25),
(101, '1. kapitulua: Erabakia', 26),
(102, '2. kapitulua: Ikaskuntza', 26),
(103, '3. kapitulua: Erabakia', 26),
(104, '4. kapitulua: Sekretua', 26),
(105, '1. kapitulua: Etxera bueltan', 27),
(106, '2. kapitulua: Bidea', 27),
(107, '3. kapitulua: Itzulera', 27),
(108, '4. kapitulua: Ikaskuntza', 27),
(109, '1. kapitulua: Erabakia', 28),
(110, '2. kapitulua: Hasiera', 28),
(111, '3. kapitulua: Etxera bueltan', 28),
(112, '4. kapitulua: Hasiera', 28),
(113, '1. kapitulua: Hasiera', 29),
(114, '2. kapitulua: Sekretua', 29),
(115, '3. kapitulua: Ikaskuntza', 29),
(116, '4. kapitulua: Ezustekoa', 29),
(117, '1. kapitulua: Ikaskuntza', 30),
(118, '2. kapitulua: Hasiera', 30),
(119, '3. kapitulua: Itzulera', 30),
(120, '4. kapitulua: Erabakia', 30),
(121, '1. kapitulua: Gezurra', 31),
(122, '2. kapitulua: Sekretua', 31),
(123, '3. kapitulua: Bidea', 31),
(124, '4. kapitulua: Bidea', 31),
(125, '1. kapitulua: Gezurra', 32),
(126, '2. kapitulua: Itzulera', 32),
(127, '3. kapitulua: Gezurra', 32),
(128, '4. kapitulua: Gezurra', 32),
(129, '1. kapitulua: Gezurra', 33),
(130, '2. kapitulua: Ikaskuntza', 33),
(131, '3. kapitulua: Itzulera', 33),
(132, '4. kapitulua: Erabakia', 33),
(133, '1. kapitulua: Bidea', 34),
(134, '2. kapitulua: Bidea', 34),
(135, '3. kapitulua: Etxera bueltan', 34),
(136, '4. kapitulua: Ikaskuntza', 34),
(137, '1. kapitulua: Gezurra', 35),
(138, '2. kapitulua: Azken deia', 35),
(139, '3. kapitulua: Etxera bueltan', 35),
(140, '4. kapitulua: Erabakia', 35),
(141, '1. kapitulua: Sekretua', 36),
(142, '2. kapitulua: Gezurra', 36),
(143, '3. kapitulua: Gezurra', 36),
(144, '4. kapitulua: Sekretua', 36),
(145, '1. kapitulua: Sekretua', 37),
(146, '2. kapitulua: Ikaskuntza', 37),
(147, '3. kapitulua: Ezustekoa', 37),
(148, '4. kapitulua: Itzulera', 37),
(149, '1. kapitulua: Sekretua', 38),
(150, '2. kapitulua: Itzulera', 38),
(151, '3. kapitulua: Gezurra', 38),
(152, '4. kapitulua: Bidea', 38),
(153, '1. kapitulua: Bidea', 39),
(154, '2. kapitulua: Hasiera', 39),
(155, '3. kapitulua: Erabakia', 39),
(156, '4. kapitulua: Itzulera', 39),
(157, '1. kapitulua: Azken deia', 40),
(158, '2. kapitulua: Azken deia', 40),
(159, '3. kapitulua: Ikaskuntza', 40),
(160, '4. kapitulua: Bidea', 40),
(161, '1. kapitulua: Etxera bueltan', 41),
(162, '2. kapitulua: Erabakia', 41),
(163, '3. kapitulua: Etxera bueltan', 41),
(164, '4. kapitulua: Azken deia', 41),
(165, '1. kapitulua: Ikaskuntza', 42),
(166, '2. kapitulua: Etxera bueltan', 42),
(167, '3. kapitulua: Itzulera', 42),
(168, '4. kapitulua: Sekretua', 42),
(169, '1. kapitulua: Erabakia', 43),
(170, '2. kapitulua: Gezurra', 43),
(171, '3. kapitulua: Ikaskuntza', 43),
(172, '4. kapitulua: Etxera bueltan', 43),
(173, '1. kapitulua: Bidea', 44),
(174, '2. kapitulua: Ezustekoa', 44),
(175, '3. kapitulua: Ezustekoa', 44),
(176, '4. kapitulua: Hasiera', 44),
(177, '1. kapitulua: Azken deia', 45),
(178, '2. kapitulua: Sekretua', 45),
(179, '3. kapitulua: Etxera bueltan', 45),
(180, '4. kapitulua: Etxera bueltan', 45),
(181, '1. kapitulua: Ikaskuntza', 46),
(182, '2. kapitulua: Erabakia', 46),
(183, '3. kapitulua: Erabakia', 46),
(184, '4. kapitulua: Erabakia', 46),
(185, '1. kapitulua: Sekretua', 47),
(186, '2. kapitulua: Azken deia', 47),
(187, '3. kapitulua: Azken deia', 47),
(188, '4. kapitulua: Hasiera', 47),
(189, '1. kapitulua: Ezustekoa', 48),
(190, '2. kapitulua: Hasiera', 48),
(191, '3. kapitulua: Sekretua', 48),
(192, '4. kapitulua: Erabakia', 48),
(193, '1. kapitulua: Etxera bueltan', 49),
(194, '2. kapitulua: Ezustekoa', 49),
(195, '3. kapitulua: Sekretua', 49),
(196, '4. kapitulua: Bidea', 49),
(197, '1. kapitulua: Ezustekoa', 50),
(198, '2. kapitulua: Etxera bueltan', 50),
(199, '3. kapitulua: Erabakia', 50),
(200, '4. kapitulua: Hasiera', 50),
(201, '1. kapitulua: Itzulera', 51),
(202, '2. kapitulua: Ikaskuntza', 51),
(203, '3. kapitulua: Itzulera', 51),
(204, '4. kapitulua: Hasiera', 51),
(205, '1. kapitulua: Sekretua', 52),
(206, '2. kapitulua: Bidea', 52),
(207, '3. kapitulua: Sekretua', 52),
(208, '4. kapitulua: Itzulera', 52);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pelikulak`
--

CREATE TABLE `pelikulak` (
  `ID_EDUKIAK` int(11) NOT NULL,
  `Zuzendaria` varchar(100) DEFAULT NULL,
  `Iraupena_min` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pelikulak`
--

INSERT INTO `pelikulak` (`ID_EDUKIAK`, `Zuzendaria`, `Iraupena_min`) VALUES
(1, 'Nerea Olaizola', 113),
(2, 'Jon Urrutia', 149),
(3, 'Mikel Zubizarreta', 109),
(4, 'Laura Garmendia', 98),
(5, 'Maite Goikoetxea', 114),
(6, 'Mikel Zubizarreta', 153),
(7, 'Nerea Olaizola', 131),
(8, 'Ander Ibarra', 82),
(9, 'Laura Garmendia', 132),
(10, 'Laura Garmendia', 92),
(11, 'Nerea Olaizola', 149),
(12, 'Ane Agirre', 134),
(13, 'Laura Garmendia', 122),
(14, 'Inaki Etxeberria', 131),
(15, 'Jon Urrutia', 81),
(16, 'Mikel Zubizarreta', 151),
(17, 'Mikel Zubizarreta', 96),
(18, 'Laura Garmendia', 154),
(19, 'Ander Ibarra', 140),
(20, 'Nerea Olaizola', 123),
(21, 'Inaki Etxeberria', 84),
(22, 'Ane Agirre', 95),
(23, 'Mikel Zubizarreta', 121),
(24, 'Inaki Etxeberria', 106),
(25, 'Nerea Olaizola', 145);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfil`
--

CREATE TABLE `perfil` (
  `ID_PERFIL` int(11) NOT NULL,
  `Mota` varchar(50) NOT NULL,
  `NAN` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `perfil`
--

INSERT INTO `perfil` (`ID_PERFIL`, `Mota`, `NAN`) VALUES
(1, 'Heldua', '76901508L'),
(2, 'Heldua', '25629378H'),
(3, 'Heldua', '67102035H'),
(4, 'Heldua', '77962320W'),
(5, 'Heldua', '75905026N'),
(6, 'Heldua', '63438575K'),
(7, 'Heldua', '44714533A'),
(8, 'Heldua', '66366902B'),
(9, 'Heldua', '74315788M'),
(10, 'Heldua', '78846905F'),
(11, 'Heldua', '79523069V'),
(12, 'Heldua', '13405927D'),
(13, 'Heldua', '40135217X'),
(14, 'Heldua', '27313932Y'),
(15, 'Heldua', '16561596D'),
(16, 'Heldua', '23767568N'),
(17, 'Heldua', '67634371L'),
(18, 'Heldua', '73087744T'),
(19, 'Heldua', '29114289S'),
(20, 'Heldua', '74708126D'),
(21, 'Heldua', '40726097C'),
(22, 'Heldua', '26376341X'),
(23, 'Heldua', '71310167R'),
(24, 'Heldua', '73002611J'),
(25, 'Heldua', '43689519F'),
(26, 'Heldua', '63966306V'),
(27, 'Heldua', '51289034T'),
(28, 'Heldua', '77363825J'),
(29, 'Heldua', '74275917Q'),
(30, 'Heldua', '63948553C'),
(31, 'Heldua', '68125246M'),
(32, 'Heldua', '37183296R'),
(33, 'Heldua', '49510228Z'),
(34, 'Heldua', '46109392G'),
(35, 'Heldua', '11245123D'),
(36, 'Heldua', '14443850B'),
(37, 'Heldua', '30111687H'),
(38, 'Heldua', '71502247P'),
(39, 'Heldua', '75701930Y'),
(40, 'Heldua', '58309773N'),
(41, 'Heldua', '36821744D'),
(42, 'Heldua', '44911442D'),
(43, 'Heldua', '75171986M'),
(44, 'Heldua', '72633522M'),
(45, 'Heldua', '78621065G'),
(46, 'Heldua', '76727300J'),
(47, 'Heldua', '68281295E'),
(48, 'Heldua', '14512393Z'),
(49, 'Heldua', '48932423S'),
(50, 'Heldua', '52500997R'),
(51, 'Heldua', '71425491A'),
(52, 'Heldua', '23203533Y'),
(53, 'Heldua', '68847902R'),
(54, 'Heldua', '79145394W'),
(55, 'Heldua', '44739729Z'),
(56, 'Heldua', '70789987N'),
(57, 'Heldua', '34568398L'),
(58, 'Heldua', '67146759F'),
(59, 'Heldua', '74309920W'),
(60, 'Heldua', '18629549D'),
(61, 'Nerabea', '34568398L'),
(62, 'Haurra', '29114289S'),
(63, 'Nerabea', '29114289S'),
(64, 'Haurra', '74708126D'),
(65, 'Nerabea', '40726097C'),
(66, 'Haurra', '11245123D'),
(67, 'Nerabea', '40135217X'),
(68, 'Haurra', '68281295E'),
(69, 'Haurra', '79523069V'),
(70, 'Haurra', '66366902B');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plana`
--

CREATE TABLE `plana` (
  `ID_PLANA` int(11) NOT NULL,
  `Mota` varchar(50) NOT NULL,
  `Prezioa` decimal(6,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `plana`
--

INSERT INTO `plana` (`ID_PLANA`, `Mota`, `Prezioa`) VALUES
(1, 'Basikoa', 5.99),
(2, 'Estandarra', 10.99),
(3, 'Premium', 17.99);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `serieak`
--

CREATE TABLE `serieak` (
  `ID_EDUKIAK` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `serieak`
--

INSERT INTO `serieak` (`ID_EDUKIAK`) VALUES
(41),
(42),
(43),
(44),
(45),
(46),
(47),
(48),
(49),
(50),
(51),
(52),
(53),
(54),
(55),
(56),
(57),
(58),
(59),
(60);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `denboraldiak`
--
ALTER TABLE `denboraldiak`
  ADD PRIMARY KEY (`ID_DENBORALDIA`),
  ADD KEY `ID_EDUKIAK` (`ID_EDUKIAK`);

--
-- Indices de la tabla `doku`
--
ALTER TABLE `doku`
  ADD PRIMARY KEY (`ID_EDUKIAK`);

--
-- Indices de la tabla `edukiak`
--
ALTER TABLE `edukiak`
  ADD PRIMARY KEY (`ID_EDUKIAK`);

--
-- Indices de la tabla `erabiltzailea`
--
ALTER TABLE `erabiltzailea`
  ADD PRIMARY KEY (`NAN`),
  ADD UNIQUE KEY `Emaila` (`Emaila`),
  ADD KEY `ID_PLANA` (`ID_PLANA`);

--
-- Indices de la tabla `harpidetza`
--
ALTER TABLE `harpidetza`
  ADD PRIMARY KEY (`ID_HARPIDETZA`),
  ADD KEY `ID_PLANA` (`ID_PLANA`),
  ADD KEY `harpidetza_ibfk_2` (`NAN`);

--
-- Indices de la tabla `ikusi`
--
ALTER TABLE `ikusi`
  ADD PRIMARY KEY (`ID_PERFIL`,`ID_EDUKIAK`,`Bistaratzeko`),
  ADD KEY `ID_EDUKIAK` (`ID_EDUKIAK`);

--
-- Indices de la tabla `kapituloak`
--
ALTER TABLE `kapituloak`
  ADD PRIMARY KEY (`ID_KAPITULUAK`),
  ADD KEY `ID_DENBORALDIA` (`ID_DENBORALDIA`);

--
-- Indices de la tabla `pelikulak`
--
ALTER TABLE `pelikulak`
  ADD PRIMARY KEY (`ID_EDUKIAK`);

--
-- Indices de la tabla `perfil`
--
ALTER TABLE `perfil`
  ADD PRIMARY KEY (`ID_PERFIL`),
  ADD KEY `NAN` (`NAN`);

--
-- Indices de la tabla `plana`
--
ALTER TABLE `plana`
  ADD PRIMARY KEY (`ID_PLANA`);

--
-- Indices de la tabla `serieak`
--
ALTER TABLE `serieak`
  ADD PRIMARY KEY (`ID_EDUKIAK`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `denboraldiak`
--
ALTER TABLE `denboraldiak`
  MODIFY `ID_DENBORALDIA` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT de la tabla `edukiak`
--
ALTER TABLE `edukiak`
  MODIFY `ID_EDUKIAK` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de la tabla `harpidetza`
--
ALTER TABLE `harpidetza`
  MODIFY `ID_HARPIDETZA` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `kapituloak`
--
ALTER TABLE `kapituloak`
  MODIFY `ID_KAPITULUAK` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT de la tabla `perfil`
--
ALTER TABLE `perfil`
  MODIFY `ID_PERFIL` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT de la tabla `plana`
--
ALTER TABLE `plana`
  MODIFY `ID_PLANA` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `denboraldiak`
--
ALTER TABLE `denboraldiak`
  ADD CONSTRAINT `denboraldiak_ibfk_1` FOREIGN KEY (`ID_EDUKIAK`) REFERENCES `serieak` (`ID_EDUKIAK`) ON DELETE CASCADE;

--
-- Filtros para la tabla `doku`
--
ALTER TABLE `doku`
  ADD CONSTRAINT `doku_ibfk_1` FOREIGN KEY (`ID_EDUKIAK`) REFERENCES `edukiak` (`ID_EDUKIAK`) ON DELETE CASCADE;

--
-- Filtros para la tabla `erabiltzailea`
--
ALTER TABLE `erabiltzailea`
  ADD CONSTRAINT `erabiltzailea_ibfk_1` FOREIGN KEY (`ID_PLANA`) REFERENCES `plana` (`ID_PLANA`);

--
-- Filtros para la tabla `harpidetza`
--
ALTER TABLE `harpidetza`
  ADD CONSTRAINT `harpidetza_ibfk_1` FOREIGN KEY (`ID_PLANA`) REFERENCES `plana` (`ID_PLANA`),
  ADD CONSTRAINT `harpidetza_ibfk_2` FOREIGN KEY (`NAN`) REFERENCES `erabiltzailea` (`NAN`);

--
-- Filtros para la tabla `ikusi`
--
ALTER TABLE `ikusi`
  ADD CONSTRAINT `ikusi_ibfk_1` FOREIGN KEY (`ID_PERFIL`) REFERENCES `perfil` (`ID_PERFIL`),
  ADD CONSTRAINT `ikusi_ibfk_2` FOREIGN KEY (`ID_EDUKIAK`) REFERENCES `edukiak` (`ID_EDUKIAK`);

--
-- Filtros para la tabla `kapituloak`
--
ALTER TABLE `kapituloak`
  ADD CONSTRAINT `kapituloak_ibfk_1` FOREIGN KEY (`ID_DENBORALDIA`) REFERENCES `denboraldiak` (`ID_DENBORALDIA`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pelikulak`
--
ALTER TABLE `pelikulak`
  ADD CONSTRAINT `pelikulak_ibfk_1` FOREIGN KEY (`ID_EDUKIAK`) REFERENCES `edukiak` (`ID_EDUKIAK`) ON DELETE CASCADE;

--
-- Filtros para la tabla `perfil`
--
ALTER TABLE `perfil`
  ADD CONSTRAINT `perfil_ibfk_1` FOREIGN KEY (`NAN`) REFERENCES `erabiltzailea` (`NAN`);

--
-- Filtros para la tabla `serieak`
--
ALTER TABLE `serieak`
  ADD CONSTRAINT `serieak_ibfk_1` FOREIGN KEY (`ID_EDUKIAK`) REFERENCES `edukiak` (`ID_EDUKIAK`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
