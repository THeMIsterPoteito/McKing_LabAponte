USE `5to_McKingYa`;

DELIMITER ##

-- CADENAS Y CATEGORIAS

DROP PROCEDURE IF EXISTS crearCadena ##
CREATE PROCEDURE crearCadena(
    unnombre VARCHAR(45)
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El nombre de la cadena no puede estar vacio.';
	END IF;
		INSERT INTO Cadena (nombre, activo)
		VALUES (unnombre, TRUE);

		SELECT LAST_INSERT_ID() AS idCadena;
END ##

DROP PROCEDURE IF EXISTS editarCadena ##
CREATE PROCEDURE editarCadena(
    unidCadena INT,
    unnombre VARCHAR(45),
    unactivo BOOLEAN
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nombre de la cadena no puede estar vacio.';
	END IF;
		UPDATE Cadena
		SET nombre = unnombre,
			activo = unactivo
		WHERE idCadena = unidCadena;

		SELECT ROW_COUNT() AS afectadas;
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

DROP PROCEDURE IF EXISTS obtenerCadenaPorId ##
CREATE PROCEDURE obtenerCadenaPorId(
    unidCadena INT
)
BEGIN
    SELECT idCadena, nombre, activo
    FROM Cadena
    WHERE idCadena = unidCadena;
END ##

DROP PROCEDURE IF EXISTS crearCategoria ##
CREATE PROCEDURE crearCategoria(
    unidCadena INT,
    unnombre VARCHAR(45)
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El nombre de la categoria no puede estar vacio.';
	END IF;
		INSERT INTO Categoria (idCadena, nombre, activa)
		VALUES (unidCadena, unnombre, TRUE);

		SELECT LAST_INSERT_ID() AS idCategoria;
END ##

DROP PROCEDURE IF EXISTS editarCategoria ##
CREATE PROCEDURE editarCategoria(
    unidCategoria INT,
    unnombre VARCHAR(45),
    unactiva BOOLEAN
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000';
		SET MESSAGE_TEXT = 'El nombre de la categoria no puede estar vacio.';
    END IF;
		UPDATE Categoria
		SET nombre = unnombre,
			activa = unactiva
		WHERE idCategoria = unidCategoria;

		SELECT ROW_COUNT() AS afectadas;
END ##

DROP PROCEDURE IF EXISTS obtenerCategoriaPorId ##
CREATE PROCEDURE obtenerCategoriaPorId(
    unidCategoria INT
)
BEGIN
    SELECT idCategoria, idCadena, nombre, activa
    FROM Categoria
    WHERE idCategoria = unidCategoria;
END ##

-- PRODUCTOS, COMBOS Y CATALOGO

DROP PROCEDURE IF EXISTS crearProducto ##
CREATE PROCEDURE crearProducto(
    unnombre VARCHAR(100),
    untipo ENUM('PRODUCTO', 'COMBO'),
    unadescripcion VARCHAR(255)
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000';
		SET MESSAGE_TEXT = 'El nombre del producto no puede estar vacio.';
    END IF;
    
		INSERT INTO Producto (nombre, tipo, descripcion)
		VALUES (unnombre, untipo, unadescripcion);

		SELECT LAST_INSERT_ID() AS idProducto;
END ##

DROP PROCEDURE IF EXISTS editarProducto ##
CREATE PROCEDURE editarProducto(
    unidProducto INT,
    unnombre VARCHAR(100),
    unadescripcion VARCHAR(255)
)
BEGIN
    IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000';
		SET MESSAGE_TEXT = 'El nombre del producto no puede estar vacio.';
    END IF;
		UPDATE Producto
		SET nombre = unnombre,
			descripcion = unadescripcion
		WHERE idProducto = unidProducto;

		SELECT ROW_COUNT() AS afectadas;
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

    SELECT LAST_INSERT_ID() AS idCadenaProducto;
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

    SELECT ROW_COUNT() AS afectadas;
END ##

DROP PROCEDURE IF EXISTS obtenerCadenaProductoPorId ##
CREATE PROCEDURE obtenerCadenaProductoPorId(
    unidCadenaProducto INT
)
BEGIN
    SELECT cp.idCadenaProducto,
           cp.idCadena,
           cp.idProducto,
           cp.idCategoria,
           pr.nombre,
           pr.tipo,
           pr.descripcion,
           cp.precio,
           cp.urlImagen,
           cp.disponible,
           cat.activa AS categoriaActiva
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    JOIN Categoria cat ON cat.idCategoria = cp.idCategoria
    WHERE cp.idCadenaProducto = unidCadenaProducto;
END ##

DROP PROCEDURE IF EXISTS eliminarComponentesCombo ##
CREATE PROCEDURE eliminarComponentesCombo(
    unidCombo INT,
    unidCadena INT
)
BEGIN
    DELETE FROM ComboComponente
    WHERE idCombo = unidCombo
      AND idCadena = unidCadena;

    SELECT ROW_COUNT() AS afectadas;
END ##

DROP PROCEDURE IF EXISTS agregarComponenteCombo ##
CREATE PROCEDURE agregarComponenteCombo(
    unidCombo INT,
    unidComponente INT,
    unidCadena INT,
    uncantidad INT
)
BEGIN
    DECLARE vTipoCombo VARCHAR(20);
    DECLARE vTipoComponente VARCHAR(20);

    SELECT pr.tipo
    INTO vTipoCombo
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cp.idCadenaProducto = unidCombo
      AND cp.idCadena = unidCadena;

    SELECT pr.tipo
    INTO vTipoComponente
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cp.idCadenaProducto = unidComponente
      AND cp.idCadena = unidCadena;

    IF vTipoCombo IS NULL OR vTipoCombo <> 'COMBO' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El item principal del combo no es un COMBO de la cadena indicada.';
    END IF;

    IF vTipoComponente IS NULL OR vTipoComponente <> 'PRODUCTO' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El componente del combo debe ser un PRODUCTO de la misma cadena.';
    END IF;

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
    SELECT cp.idCadenaProducto,
           pr.idProducto,
           pr.nombre,
           pr.tipo,
           pr.descripcion,
           cp.precio,
           cp.urlImagen,
           cp.disponible,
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

DROP PROCEDURE IF EXISTS consultarVigenciaItems ##
CREATE PROCEDURE consultarVigenciaItems(
    unidCadena INT
)
BEGIN
    SELECT cp.idCadenaProducto,
           cp.idCadena,
           pr.nombre,
           pr.tipo,
           cp.precio,
           cp.disponible,
           cat.activa AS categoriaActiva
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    JOIN Categoria cat ON cat.idCategoria = cp.idCategoria
    WHERE cp.idCadena = unidCadena;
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
           cp.idProducto,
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

-- CLIENTES Y PEDIDOS (TRANSACCION EN REPOSITORIO DAPPER)

DROP PROCEDURE IF EXISTS obtenerClientePorId ##
CREATE PROCEDURE obtenerClientePorId(
    unidCliente INT
)
BEGIN
    SELECT idCliente, nombre, apellido, email
    FROM Cliente
    WHERE idCliente = unidCliente;
END ##

DROP PROCEDURE IF EXISTS crearPedido ##
CREATE PROCEDURE crearPedido(
    unidCliente INT,
    unidCadena INT,
    untotal DECIMAL(10,2)
)
BEGIN
    INSERT INTO Pedido (idCliente, idCadena, fecha, estado, total)
    VALUES (unidCliente, unidCadena, CURRENT_TIMESTAMP, 'CONFIRMADO', untotal);

    SELECT LAST_INSERT_ID() AS idPedido;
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
