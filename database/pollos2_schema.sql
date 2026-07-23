-- Esquema de la base de datos "pollos2" (e-commerce de camisetas)
-- Nota: se excluyeron los datos de usuarios, carrito, favoritos, ventas y sesiones
-- del volcado original porque contenían datos de prueba (incluyendo contraseñas
-- en texto plano) usados durante el desarrollo. Solo se deja el catálogo de
-- productos como dato de ejemplo, ya que no es información sensible.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- --------------------------------------------------------

CREATE TABLE `carrito` (
  `id_carrito` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_total` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_carrito`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_producto` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

CREATE TABLE `favoritos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_producto` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_producto` varchar(200) NOT NULL,
  `precio` int(11) NOT NULL,
  `stock` int(11) NOT NULL,
  `descripcion` varchar(300) DEFAULT NULL,
  `equipo` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Datos de ejemplo (catálogo de productos, no es información sensible)
INSERT INTO `productos` (`id_producto`, `nombre_producto`, `precio`, `stock`, `descripcion`, `equipo`) VALUES
(1, 'Camiseta de Inter 2024', 19999, 72, 'La camiseta de Inter 2024 es la esencia del fervor futbolístico...', 'inter'),
(2, 'Camiseta de España 2024', 59999, 36, 'La camiseta de España 2024 es un símbolo de pasión y estilo...', 'España'),
(3, 'Camiseta de Brasil 2024', 49999, 72, 'La camiseta de Brasil 2024 es una pieza icónica que refleja la pasión y el legado futbolístico del país...', 'Brasil'),
(4, 'Camiseta del Bayern Munich 2024', 54999, 69, 'La camiseta del Bayern Munich 2024 es un símbolo de excelencia y pasión futbolística...', 'Bayern Munich'),
(5, 'Tercera equipación de Brasil 2024', 39999, 59, 'La tercera equipación de Brasil 2024 es un símbolo de innovación y estilo...', 'Brasil'),
(6, 'Camiseta del Paris Saint-Germain (PSG) 2024', 49999, 90, 'La camiseta del PSG 2024 es un emblema de elegancia y prestigio en el mundo del fútbol...', 'PSG'),
(7, 'Camiseta de los Phoenix Suns', 29999, 48, 'La camiseta de los Phoenix Suns es un símbolo del sol y la energía en la NBA...', 'Phoenix Suns'),
(8, 'Camiseta de los Chicago Bulls', 19999, 66, 'La camiseta de los Chicago Bulls es un ícono del baloncesto y la pasión deportiva...', 'Chicago Bulls'),
(9, 'Camiseta negra de los Dallas Mavericks', 24999, 47, 'La camiseta negra de los Dallas Mavericks es un símbolo de fuerza y determinación en el baloncesto...', 'Dallas Mavericks'),
(10, 'Camiseta de los Dallas Mavericks', 22999, 80, 'La camiseta de los Dallas Mavericks es un símbolo de audacia y excelencia en el baloncesto...', 'Dallas Mavericks'),
(11, 'Camiseta de los Brooklyn Nets', 29999, 89, 'La camiseta de los Brooklyn Nets es un símbolo de la energía y la determinación en las canchas de baloncesto...', 'Brooklyn Nets'),
(12, 'Camiseta de baloncesto del Celtic 2024', 27999, 70, 'La camiseta de baloncesto del Celtic 2024 es una representación de la tradición y el espíritu competitivo del equipo escocés...', 'Celtic');

-- --------------------------------------------------------

CREATE TABLE `sessions` (
  `session_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `expires` int(11) UNSIGNED NOT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_usuario` varchar(200) NOT NULL,
  `pass_usuario` varchar(200) NOT NULL,
  `email_usuario` varchar(300) DEFAULT NULL,
  `telefono_usuario` varchar(10) DEFAULT NULL,
  `rol` enum('cliente','admin') NOT NULL,
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_venta`),
  KEY `id_producto` (`id_producto`),
  KEY `id_usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Llaves foráneas

ALTER TABLE `carrito`
  ADD CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `carrito_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

ALTER TABLE `favoritos`
  ADD CONSTRAINT `favoritos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `favoritos_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  ADD CONSTRAINT `ventas_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

COMMIT;

-- Nota: para poder probar el login, crea un usuario manualmente, por ejemplo:
-- INSERT INTO usuarios (nombre_usuario, pass_usuario, email_usuario, telefono_usuario, rol)
-- VALUES ('admin', 'CAMBIAR_ESTA_CLAVE', 'tu_correo@ejemplo.com', '+56900000000', 'admin');
