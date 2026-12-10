CREATE DATABASE IF NOT EXISTS 5to_McKingYa;
USE 5to_McKingYa;

-- Clientes ficticios (no hay inicio de sesión: se identifican por ID)
CREATE TABLE clientes (
  idClientes INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre     VARCHAR(45)  NOT NULL,
  correo     VARCHAR(45)  NOT NULL,
  creadoEn   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_clientes_correo (correo)
);

CREATE TABLE cadenas (
  idCadenas  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre     VARCHAR(45)  NOT NULL,
  activo     INT   		  NOT NULL DEFAULT 1,
  creadaEn   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_cadenas_nombre (nombre)
);
