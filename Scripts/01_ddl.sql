CREATE DATABASE IF NOT EXISTS `5to_McKingYa`;
USE `5to_McKingYa`;

CREATE TABLE IF NOT EXISTS Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL,
    apellido VARCHAR(45) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Cadena (
    idCadena INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL UNIQUE,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS Categoria (
    idCategoria INT AUTO_INCREMENT PRIMARY KEY,
    idCadena INT NOT NULL,
    nombre VARCHAR(45) NOT NULL,
    activa BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (idCadena, nombre),
    UNIQUE (idCategoria, idCadena),
    FOREIGN KEY (idCadena) REFERENCES Cadena(idCadena)
);

CREATE TABLE IF NOT EXISTS Producto (
    idProducto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    tipo ENUM('PRODUCTO', 'COMBO') NOT NULL,
    descripcion VARCHAR(255) NULL
);

CREATE TABLE IF NOT EXISTS CadenaProducto (
    idCadenaProducto INT AUTO_INCREMENT PRIMARY KEY,
    idCadena INT NOT NULL,
    idProducto INT NOT NULL,
    idCategoria INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    urlImagen VARCHAR(255) NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (idCadena, idProducto),
    UNIQUE (idCadenaProducto, idCadena),
    FOREIGN KEY (idCadena) REFERENCES Cadena(idCadena),
    FOREIGN KEY (idProducto) REFERENCES Producto(idProducto),
    FOREIGN KEY (idCategoria, idCadena) REFERENCES Categoria(idCategoria, idCadena)
);

CREATE TABLE IF NOT EXISTS ComboComponente (
    idCombo INT NOT NULL,
    idComponente INT NOT NULL,
    idCadena INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (idCombo, idComponente),
    CHECK (idCombo <> idComponente),
    FOREIGN KEY (idCombo, idCadena) REFERENCES CadenaProducto(idCadenaProducto, idCadena) ON DELETE CASCADE,
    FOREIGN KEY (idComponente, idCadena) REFERENCES CadenaProducto(idCadenaProducto, idCadena)
);

CREATE TABLE IF NOT EXISTS Pedido (
    idPedido INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    idCadena INT NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(20) NOT NULL DEFAULT 'CONFIRMADO',
    total DECIMAL(10,2) NOT NULL CHECK (total >= 0),
    UNIQUE (idPedido, idCadena),
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    FOREIGN KEY (idCadena) REFERENCES Cadena(idCadena)
);

CREATE TABLE IF NOT EXISTS PedidoLinea (
    idLinea INT AUTO_INCREMENT PRIMARY KEY,
    idPedido INT NOT NULL,
    idCadena INT NOT NULL,
    idCadenaProducto INT NOT NULL,
    nombreItem VARCHAR(100) NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precioUnitario DECIMAL(10,2) NOT NULL CHECK (precioUnitario >= 0),
    UNIQUE (idPedido, idCadenaProducto),
    INDEX (idPedido),
    INDEX (idCadenaProducto),
    FOREIGN KEY (idPedido, idCadena) REFERENCES Pedido(idPedido, idCadena),
    FOREIGN KEY (idCadenaProducto, idCadena) REFERENCES CadenaProducto(idCadenaProducto, idCadena)
);
