CREATE DATABASE IF NOT EXISTS 5to_McKingYa
USE 5to_McKingYa;

-- Tabla Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL,
    apellido VARCHAR(45) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- Tabla Cadena
CREATE TABLE Cadena (
    idCadena INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL UNIQUE,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabla Categoria
CREATE TABLE Categoria (
    idCategoria INT AUTO_INCREMENT PRIMARY KEY,
    idCadena INT NOT NULL,
    nombre VARCHAR(45) NOT NULL,
    activa BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (idCadena, nombre),
    UNIQUE (idCategoria, idCadena),
    FOREIGN KEY (idCadena) REFERENCES Cadena(idCadena)
);

-- Tabla Producto
-- Contiene los productos. El precio pertenece a la cadena.
CREATE TABLE Producto (
    idProducto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    tipo ENUM('PRODUCTO', 'COMBO') NOT NULL,
    descripcion VARCHAR(255)
);
