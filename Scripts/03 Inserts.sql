USE `5to_McKingYa`;

INSERT INTO Cliente (idCliente, nombre, apellido, email) VALUES
(1, 'Thiago', 'Chadponte', 'thiago.chadponte@ejemplo.com'),
(2, 'Franco', 'Restelli', 'franco.restelli@ejemplo.com');

INSERT INTO Cadena (idCadena, nombre, activo) VALUES
(1, 'McKingYa', TRUE),
(2, 'BurgerSur', TRUE);

INSERT INTO Categoria (idCategoria, idCadena, nombre, activa) VALUES
(1, 1, 'Hamburguesas', TRUE),
(2, 1, 'Bebidas', TRUE),
(3, 1, 'Combos', TRUE),
(4, 2, 'Hamburguesas', TRUE),
(5, 2, 'Bebidas', TRUE),
(6, 2, 'Combos', TRUE);

INSERT INTO Producto (idProducto, nombre, tipo, descripcion) VALUES
(1, 'Hamburguejas Al Vapor', 'PRODUCTO', 'Pan, Medallon de carne, queso, lechuga y tomate'),
(2, 'Papas Fritas Medianas', 'PRODUCTO', 'Porcion clasica de papas fritas'),
(3, 'Limonada', 'PRODUCTO', 'Limonada fresca de 500 ml'),
(4, 'Combo Clasico', 'COMBO', 'Hamburguesa Clasica + Papas Fritas Medianas + Limonada'),
(5, 'Doble Bacon', 'PRODUCTO', 'Doble carne, cheddar y panceta ahumada'),
(6, 'Gaseosa Cola', 'PRODUCTO', 'Gaseosa en lata de 354 ml'),
(7, 'Combo Bacon', 'COMBO', 'Doble Bacon + Papas Fritas Medianas + Gaseosa Cola');

INSERT INTO CadenaProducto (
idCadenaProducto,
idCadena,
idProducto,
idCategoria,
precio,
urlImagen,
disponible
) VALUES
-- Cadena 1: McKingYa
(1, 1, 1, 1, 2400.00, 'https://example.com/img/clasica.jpg', TRUE),
(2, 1, 2, 1, 1100.00, 'https://example.com/img/papas.jpg', TRUE),
(3, 1, 3, 2, 900.00, 'https://example.com/img/limonada.jpg', TRUE),
(4, 1, 4, 3, 3200.00, 'https://example.com/img/combo-clasico.jpg', TRUE),
(5, 1, 5, 1, 2900.00, 'https://example.com/img/doble-bacon.jpg', FALSE),

-- Cadena 2: BurgerSur
(6, 2, 1, 4, 2500.00, 'https://example.com/img/bs-clasica.jpg', TRUE),
(7, 2, 2, 4, 1200.00, 'https://example.com/img/bs-papas.jpg', TRUE),
(8, 2, 6, 5, 1000.00, 'https://example.com/img/bs-cola.jpg', TRUE),
(9, 2, 7, 6, 3800.00, 'https://example.com/img/bs-combo-bacon.jpg', TRUE);

INSERT INTO ComboComponente (idCombo, idComponente, idCadena, cantidad) VALUES
-- Combo Clasico (idCadenaProducto = 4) en Cadena 1
(4, 1, 1, 1),
(4, 2, 1, 1),
(4, 3, 1, 1),

-- Combo Bacon (idCadenaProducto = 9) en Cadena 2
(9, 6, 2, 1),
(9, 7, 2, 1),
(9, 8, 2, 1);

-- Pedido 1 (Cliente 1, Cadena 1): 2 x $3.200 + 1 x $900 = $7.300
INSERT INTO Pedido (idPedido, idCliente, idCadena, fecha, estado, total) VALUES
(1, 1, 1, '2026-12-10 13:15:00', 'CONFIRMADO', 7300.00);

INSERT INTO PedidoLinea (
idLinea,
idPedido,
idCadena,
idCadenaProducto,
nombreItem,
cantidad,
precioUnitario
) 
VALUES
(1, 1, 1, 4, 'Combo Clasico', 2, 3200.00),
(2, 1, 1, 3, 'Limonada', 1, 900.00);

-- Pedido 2 (Cliente 2, Cadena 2): 1 x $3.800 + 1 x $1.000 = $4.800
INSERT INTO Pedido (idPedido, idCliente, idCadena, fecha, estado, total) VALUES
(2, 2, 2, '2026-12-11 20:40:00', 'CONFIRMADO', 4800.00);

INSERT INTO PedidoLinea (
idLinea,
idPedido,
idCadena,
idCadenaProducto,
nombreItem,
cantidad,
precioUnitario
) VALUES
(3, 2, 2, 9, 'Combo Bacon', 1, 3800.00),
(4, 2, 2, 8, 'Gaseosa Cola', 1, 1000.00);
