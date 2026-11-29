-- ===================================================================
--  PonteChetado - Modelo de datos (solo estructura)
--  21 tablas con sus columnas, llaves primarias, llaves foráneas
--  e índices. No trae datos.
--
--  Para ver el diagrama: MySQL Workbench > File > Import >
--  Reverse Engineer MySQL Create Script, y elegir este archivo.
--  Para crear la base con datos de catálogo usar instalacion_completa.sql
-- ===================================================================

CREATE DATABASE IF NOT EXISTS pontechetado CHARACTER SET utf8mb4;
USE pontechetado;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ---------- avatares ----------
CREATE TABLE IF NOT EXISTS `avatares` (
  `usuario_id` int NOT NULL,
  `genero` enum('masculino','femenino') NOT NULL DEFAULT 'masculino',
  `contextura` enum('delgada','media','gruesa') NOT NULL DEFAULT 'media',
  `piel` tinyint NOT NULL DEFAULT '1',
  `peinado` tinyint NOT NULL DEFAULT '0',
  `color_pelo` tinyint NOT NULL DEFAULT '0',
  `color_ropa` tinyint NOT NULL DEFAULT '0',
  `actualizado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- chat_mensajes ----------
CREATE TABLE IF NOT EXISTS `chat_mensajes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `rol` enum('usuario','bot') NOT NULL,
  `texto` text NOT NULL,
  `respuesta_id` int DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_chat_usuario` (`usuario_id`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- chatbot_respuestas ----------
CREATE TABLE IF NOT EXISTS `chatbot_respuestas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tema` varchar(50) NOT NULL,
  `palabras_clave` text NOT NULL,
  `respuesta` text NOT NULL,
  `ejemplo` varchar(150) DEFAULT NULL,
  `es_respaldo` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_chatbot_tema` (`tema`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- codigos_premium ----------
CREATE TABLE IF NOT EXISTS `codigos_premium` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dias` smallint unsigned NOT NULL DEFAULT '30',
  `usado_por` int unsigned DEFAULT NULL,
  `usado_en` datetime DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `fk_codigo_usuario` (`usado_por`),
  CONSTRAINT `fk_codigo_usuario` FOREIGN KEY (`usado_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- divisiones_objetivo ----------
CREATE TABLE IF NOT EXISTS `divisiones_objetivo` (
  `objetivo_id` int NOT NULL,
  `dias_por_semana` tinyint NOT NULL,
  `orden` tinyint NOT NULL,
  `plantilla_id` int NOT NULL,
  PRIMARY KEY (`objetivo_id`,`dias_por_semana`,`orden`),
  KEY `fk_division_plantilla` (`plantilla_id`),
  CONSTRAINT `fk_division_objetivo` FOREIGN KEY (`objetivo_id`) REFERENCES `objetivos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_division_plantilla` FOREIGN KEY (`plantilla_id`) REFERENCES `plantillas_rutina` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- ejercicios ----------
CREATE TABLE IF NOT EXISTS `ejercicios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grupo_muscular` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `es_premium` tinyint(1) NOT NULL DEFAULT '0',
  `usuario_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ejercicio_nombre_usuario` (`nombre`,`usuario_id`),
  KEY `fk_ejercicio_usuario` (`usuario_id`),
  CONSTRAINT `fk_ejercicio_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- gimnasios ----------
CREATE TABLE IF NOT EXISTS `gimnasios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_gimnasios_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- historial_premium ----------
CREATE TABLE IF NOT EXISTS `historial_premium` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `gimnasio_id` int NOT NULL,
  `admin_id` int NOT NULL,
  `accion` enum('activar','quitar') NOT NULL,
  `dias` int DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_historial_usuario` (`usuario_id`),
  KEY `idx_historial_gimnasio` (`gimnasio_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- mensajes_ayuda ----------
CREATE TABLE IF NOT EXISTS `mensajes_ayuda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `solicitud_id` int NOT NULL,
  `usuario_id` int NOT NULL,
  `texto` varchar(500) NOT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `leido_en` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_mensajes_solicitud` (`solicitud_id`,`id`),
  KEY `idx_mensajes_usuario` (`usuario_id`),
  CONSTRAINT `fk_mensaje_solicitud` FOREIGN KEY (`solicitud_id`) REFERENCES `solicitudes_ayuda` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- objetivos ----------
CREATE TABLE IF NOT EXISTS `objetivos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `indicaciones` varchar(255) NOT NULL,
  `orden` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_objetivos_codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- perfiles_entrenamiento ----------
CREATE TABLE IF NOT EXISTS `perfiles_entrenamiento` (
  `usuario_id` int NOT NULL,
  `objetivo_id` int NOT NULL,
  `dias` varchar(20) NOT NULL,
  `actualizado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`usuario_id`),
  KEY `fk_perfil_objetivo` (`objetivo_id`),
  CONSTRAINT `fk_perfil_objetivo` FOREIGN KEY (`objetivo_id`) REFERENCES `objetivos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- plantilla_ejercicios ----------
CREATE TABLE IF NOT EXISTS `plantilla_ejercicios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `plantilla_id` int NOT NULL,
  `ejercicio_id` int NOT NULL,
  `series` tinyint NOT NULL,
  `repeticiones` smallint NOT NULL,
  `orden` tinyint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_plantilla_ejercicios` (`plantilla_id`,`orden`),
  CONSTRAINT `fk_pe_plantilla` FOREIGN KEY (`plantilla_id`) REFERENCES `plantillas_rutina` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- plantillas_rutina ----------
CREATE TABLE IF NOT EXISTS `plantillas_rutina` (
  `id` int NOT NULL AUTO_INCREMENT,
  `objetivo_id` int NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plantilla` (`objetivo_id`,`codigo`),
  CONSTRAINT `fk_plantilla_objetivo` FOREIGN KEY (`objetivo_id`) REFERENCES `objetivos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- ranking_posiciones ----------
CREATE TABLE IF NOT EXISTS `ranking_posiciones` (
  `usuario_id` int NOT NULL,
  `gimnasio_id` int NOT NULL,
  `posicion` int NOT NULL,
  `puntaje` decimal(7,1) NOT NULL,
  `actualizado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`usuario_id`),
  KEY `idx_ranking_gimnasio` (`gimnasio_id`,`posicion`),
  CONSTRAINT `fk_ranking_gimnasio` FOREIGN KEY (`gimnasio_id`) REFERENCES `gimnasios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- registros_peso ----------
CREATE TABLE IF NOT EXISTS `registros_peso` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int unsigned NOT NULL,
  `peso_kg` decimal(5,2) NOT NULL,
  `fecha` date NOT NULL,
  `nota` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_peso_usuario_fecha` (`usuario_id`,`fecha`),
  CONSTRAINT `fk_peso_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- rutina_ejercicios ----------
CREATE TABLE IF NOT EXISTS `rutina_ejercicios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `rutina_id` int unsigned NOT NULL,
  `ejercicio_id` int unsigned NOT NULL,
  `series` tinyint unsigned NOT NULL DEFAULT '3',
  `repeticiones` smallint unsigned NOT NULL DEFAULT '10',
  `peso_kg` decimal(6,2) DEFAULT NULL,
  `orden` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_re_rutina` (`rutina_id`),
  KEY `fk_re_ejercicio` (`ejercicio_id`),
  CONSTRAINT `fk_re_ejercicio` FOREIGN KEY (`ejercicio_id`) REFERENCES `ejercicios` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_re_rutina` FOREIGN KEY (`rutina_id`) REFERENCES `rutinas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- rutinas ----------
CREATE TABLE IF NOT EXISTS `rutinas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int unsigned NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `dia_semana` tinyint DEFAULT NULL,
  `generada` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_rutinas_usuario` (`usuario_id`),
  CONSTRAINT `fk_rutinas_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- series_entrenamiento ----------
CREATE TABLE IF NOT EXISTS `series_entrenamiento` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int unsigned NOT NULL,
  `ejercicio_id` int unsigned NOT NULL,
  `fecha` date NOT NULL,
  `numero_serie` smallint unsigned NOT NULL,
  `peso_kg` decimal(6,2) NOT NULL,
  `repeticiones` smallint unsigned NOT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_serie_ejercicio` (`ejercicio_id`),
  KEY `idx_series_usuario_fecha` (`usuario_id`,`fecha`),
  CONSTRAINT `fk_serie_ejercicio` FOREIGN KEY (`ejercicio_id`) REFERENCES `ejercicios` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_serie_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- solicitudes_ayuda ----------
CREATE TABLE IF NOT EXISTS `solicitudes_ayuda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `gimnasio_id` int NOT NULL,
  `motivo` enum('tecnica','rutina','maquina','consulta','otro') NOT NULL,
  `ejercicio_id` int DEFAULT NULL,
  `mensaje` varchar(255) DEFAULT NULL,
  `estado` enum('pendiente','atendida','cancelada') NOT NULL DEFAULT 'pendiente',
  `atendida_por` int DEFAULT NULL,
  `creada_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atendida_en` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ayuda_gimnasio` (`gimnasio_id`,`estado`,`id`),
  KEY `idx_ayuda_usuario` (`usuario_id`,`id`),
  CONSTRAINT `fk_ayuda_gimnasio` FOREIGN KEY (`gimnasio_id`) REFERENCES `gimnasios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- tokens ----------
CREATE TABLE IF NOT EXISTS `tokens` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int unsigned NOT NULL,
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expira_en` datetime NOT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_hash` (`token_hash`),
  KEY `fk_tokens_usuario` (`usuario_id`),
  CONSTRAINT `fk_tokens_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- usuarios ----------
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `premium_hasta` datetime DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `rol` enum('usuario','entrenador','admin_gimnasio','superadmin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'usuario',
  `gimnasio_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_usuarios_gimnasio` (`gimnasio_id`),
  CONSTRAINT `fk_usuarios_gimnasio` FOREIGN KEY (`gimnasio_id`) REFERENCES `gimnasios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


SET FOREIGN_KEY_CHECKS = 1;
