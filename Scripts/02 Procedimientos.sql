USE `5to_McKingYa`;

DELIMITER ##

-- =========================================================
-- CADENAS Y CATEGORIAS
-- =========================================================

DROP PROCEDURE IF EXISTS crearCadena ##
CREATE PROCEDURE crearCadena(
    unnombre VARCHAR(45)
)
BEGIN
    INSERT INTO Cadena (nombre, activo)
    VALUES (unnombre, TRUE);
END ##

DROP PROCEDURE IF EXISTS editarCadena ##
CREATE PROCEDURE editarCadena(
    unidCadena INT,
    unnombre VARCHAR(45),
    unactivo BOOLEAN
)
BEGIN
    UPDATE Cadena
    SET nombre = unnombre,
        activo = unactivo
    WHERE idCadena = unidCadena;
END ##

DROP PROCEDURE IF EXISTS listarCadenas ##
CREATE PROCEDURE listarCadenas()
BEGIN
    SELECT idCadena, nombre, activo
    FROM Cadena
    WHERE activo = TRUE
    ORDER BY nombre;
END ##

DROP PROCEDURE IF EXISTS adminListarCadenas ##
CREATE PROCEDURE adminListarCadenas()
BEGIN
    SELECT idCadena, nombre, activo
    FROM Cadena
    ORDER BY nombre;
END ##

DROP PROCEDURE IF EXISTS crearCategoria ##
CREATE PROCEDURE crearCategoria(
    unidCadena INT,
    unnombre VARCHAR(45)
)
BEGIN
    INSERT INTO Categoria (idCadena, nombre, activa)
    VALUES (unidCadena, unnombre, TRUE);
END ##

DROP PROCEDURE IF EXISTS editarCategoria ##
CREATE PROCEDURE editarCategoria(
    unidCategoria INT,
    unnombre VARCHAR(45),
    unactiva BOOLEAN
)
BEGIN
    UPDATE Categoria
    SET nombre = unnombre,
        activa = unactiva
    WHERE idCategoria = unidCategoria;
END ##

-- =========================================================
-- PRODUCTOS, COMBOS Y CATALOGO
-- =========================================================

DROP PROCEDURE IF EXISTS crearProducto ##
CREATE PROCEDURE crearProducto(
    unnombre VARCHAR(100),
    untipo ENUM('PRODUCTO', 'COMBO'),
    unadescripcion VARCHAR(255)
)
BEGIN
    INSERT INTO Producto (nombre, tipo, descripcion)
    VALUES (unnombre, untipo, unadescripcion);
END ##

DROP PROCEDURE IF EXISTS editarProducto ##
CREATE PROCEDURE editarProducto(
    unidProducto INT,
    unnombre VARCHAR(100),
    unadescripcion VARCHAR(255)
)
BEGIN
    UPDATE Producto
    SET nombre = unnombre,
        descripcion = unadescripcion
    WHERE idProducto = unidProducto;
END ##

DROP PROCEDURE IF EXISTS asignarProductoCadena ##
CREATE PROCEDURE asignarProductoCadena(
    unidCadena INT,
    unidProducto INT,
    unidCategoria INT,
    unprecio DECIMAL(10,2),
    unurlImagen VARCHAR(255),
    undisponible BOOLEAN
)
BEGIN
    INSERT INTO CadenaProducto (idCadena, idProducto, idCategoria, precio, urlImagen, disponible)
    VALUES (unidCadena, unidProducto, unidCategoria, unprecio, unurlImagen, undisponible);
END ##

DROP PROCEDURE IF EXISTS editarCadenaProducto ##
CREATE PROCEDURE editarCadenaProducto(
    unidCadenaProducto INT,
    unidCategoria INT,
    unprecio DECIMAL(10,2),
    unurlImagen VARCHAR(255),
    undisponible BOOLEAN
)
BEGIN
    UPDATE CadenaProducto
    SET idCategoria = unidCategoria,
        precio = unprecio,
        urlImagen = unurlImagen,
        disponible = undisponible
    WHERE idCadenaProducto = unidCadenaProducto;
END ##

DROP PROCEDURE IF EXISTS agregarComponenteCombo ##
CREATE PROCEDURE agregarComponenteCombo(
    unidCombo INT,
    unidComponente INT,
    unidCadena INT,
    uncantidad INT
)
BEGIN
    INSERT INTO ComboComponente (idCombo, idComponente, idCadena, cantidad)
    VALUES (unidCombo, unidComponente, unidCadena, uncantidad);
END ##

DROP PROCEDURE IF EXISTS consultarMenu ##
CREATE PROCEDURE consultarMenu(
    unidCadena INT,
    unbusqueda VARCHAR(100),
    unidCategoria INT
)
BEGIN
    SELECT pr.nombre,
           pr.tipo,
           pr.descripcion,
           cp.idCadenaProducto,
           cp.precio,
           cp.urlImagen,
           cat.idCategoria,
           cat.nombre AS categoria
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    JOIN Categoria cat ON cat.idCategoria = cp.idCategoria
    WHERE cp.idCadena = unidCadena
      AND cp.disponible = TRUE
      AND cat.activa = TRUE
      AND (unidCategoria IS NULL OR cat.idCategoria = unidCategoria)
      AND (unbusqueda IS NULL OR unbusqueda = '' OR pr.nombre LIKE CONCAT('%', unbusqueda, '%'))
    ORDER BY cat.nombre, pr.nombre;
END ##

DROP PROCEDURE IF EXISTS adminConsultarCatalogo ##
CREATE PROCEDURE adminConsultarCatalogo(
    unidCadena INT
)
BEGIN
    SELECT cat.idCategoria, cat.nombre, cat.activa
    FROM Categoria cat
    WHERE cat.idCadena = unidCadena
    ORDER BY cat.nombre;

    SELECT cp.idCadenaProducto,
           cp.idCategoria,
           pr.nombre,
           pr.tipo,
           pr.descripcion,
           cp.precio,
           cp.urlImagen,
           cp.disponible
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cp.idCadena = unidCadena
    ORDER BY pr.nombre;

    SELECT cc.idCombo,
           cc.idComponente,
           cc.cantidad,
           pr.nombre AS componente
    FROM ComboComponente cc
    JOIN CadenaProducto cp ON cp.idCadenaProducto = cc.idComponente
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cc.idCadena = unidCadena
    ORDER BY cc.idCombo, cc.idComponente;
END ##

-- =========================================================
-- PEDIDOS
-- =========================================================

DROP PROCEDURE IF EXISTS crearPedido ##
CREATE PROCEDURE crearPedido(
    unidCliente INT,
    unidCadena INT,
    untotal DECIMAL(10,2)
)
BEGIN
    START TRANSACTION;
    INSERT INTO Pedido (idCliente, idCadena, fecha, estado, total)
    VALUES (unidCliente, unidCadena, CURRENT_TIMESTAMP, 'CONFIRMADO', untotal);
    COMMIT;
END ##

DROP PROCEDURE IF EXISTS agregarLineaPedido ##
CREATE PROCEDURE agregarLineaPedido(
    unidPedido INT,
    unidCadena INT,
    unidCadenaProducto INT,
    unnombreItem VARCHAR(100),
    uncantidad INT,
    unprecioUnitario DECIMAL(10,2)
)
BEGIN
    INSERT INTO PedidoLinea (idPedido, idCadena, idCadenaProducto, nombreItem, cantidad, precioUnitario)
    VALUES (unidPedido, unidCadena, unidCadenaProducto, unnombreItem, uncantidad, unprecioUnitario);
END ##

DROP PROCEDURE IF EXISTS listarPedidosCliente ##
CREATE PROCEDURE listarPedidosCliente(
    unidCliente INT
)
BEGIN
    SELECT pe.idPedido,
           pe.idCadena,
           cad.nombre AS cadena,
           pe.fecha,
           pe.estado,
           pe.total
    FROM Pedido pe
    JOIN Cadena cad ON cad.idCadena = pe.idCadena
    WHERE pe.idCliente = unidCliente
    ORDER BY pe.fecha DESC, pe.idPedido DESC;
END ##

DROP PROCEDURE IF EXISTS consultarDetallePedido ##
CREATE PROCEDURE consultarDetallePedido(
    unidPedido INT
)
BEGIN
    SELECT pe.idPedido,
           pe.idCliente,
           pe.idCadena,
           cad.nombre AS cadena,
           pe.fecha,
           pe.estado,
           pe.total
    FROM Pedido pe
    JOIN Cadena cad ON cad.idCadena = pe.idCadena
    WHERE pe.idPedido = unidPedido;

    SELECT pl.idLinea,
           pl.idCadenaProducto,
           pl.nombreItem,
           pl.cantidad,
           pl.precioUnitario,
           pl.cantidad * pl.precioUnitario AS importe
    FROM PedidoLinea pl
    WHERE pl.idPedido = unidPedido
    ORDER BY pl.idLinea;
END ##

DELIMITER ;
