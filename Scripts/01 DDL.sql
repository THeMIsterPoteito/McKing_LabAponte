CREATE DATABASE IF NOT EXISTS 5to_McKingYa;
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

CREATE TABLE Cadena (
    idCadena INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL UNIQUE,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabla intermedia: separa un mismo producto por cadena y mantiene su precio,
-- imagen y disponibilidad propios.
CREATE TABLE CadenaProducto (
    idCadenaProducto INT AUTO_INCREMENT PRIMARY KEY,
    idCadena INT NOT NULL,
    idProducto INT NOT NULL,
    idCategoria INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    urlImagen VARCHAR(255),
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (idCadena, idProducto),
    UNIQUE (idCadenaProducto, idCadena),
    FOREIGN KEY (idCadena) REFERENCES Cadena(idCadena) ON DELETE CASCADE,
    FOREIGN KEY (idProducto) REFERENCES Producto(idProducto),
    FOREIGN KEY (idCategoria, idCadena) REFERENCES Categoria(idCategoria, idCadena)
);

-- Componentes de un combo. El producto seleccionado puede pertenecer a la misma cadena que el combo.
CREATE TABLE ComboComponente (
    idCombo INT NOT NULL,-- Tabla Cadena
    idComponente INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (idCombo, idComponente),
    FOREIGN KEY (idCombo) REFERENCES CadenaProducto(idCadenaProducto) ON DELETE CASCADE,
    FOREIGN KEY (idComponente) REFERENCES CadenaProducto(idCadenaProducto)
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

-- Tabla Pedido
CREATE TABLE Pedido (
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

-- Una línea por producto o combo confirmado. Se conservan el nombre y el precio unitario del momento de confirmación aunque cambie el catálogo.
CREATE TABLE PedidoLinea (
    idLinea INT AUTO_INCREMENT PRIMARY KEY,
    idPedido INT NOT NULL,
    idCadena INT NOT NULL,
    idCadenaProducto INT NOT NULL,
    nombreItem VARCHAR(100) NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precioUnitario DECIMAL(10,2) NOT NULL CHECK (precioUnitario >= 0),
    INDEX (idPedido),
    INDEX (idCadenaProducto),
    FOREIGN KEY (idPedido, idCadena) REFERENCES Pedido(idPedido, idCadena) ON DELETE CASCADE,
    FOREIGN KEY (idCadenaProducto, idCadena) REFERENCES CadenaProducto(idCadenaProducto, idCadena)
);
