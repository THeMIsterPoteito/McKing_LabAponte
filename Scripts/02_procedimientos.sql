USE `5to_McKingYa`;

DELIMITER ##

-- =========================================================
-- RUTINAS DE CATÁLOGO
-- =========================================================

CREATE PROCEDURE Crear_cadena(
    unnombre VARCHAR(45),
    unidCadena INT
)
BEGIN
    IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El nombre de la cadena es obligatorio';
    END IF;

    INSERT INTO Cadena (nombre, activo)
    VALUES (unnombre, TRUE);

    SET unidCadena = LAST_INSERT_ID();
END ##

CREATE PROCEDURE sp_editar_cadena(
    unidCadena INT,
    unnombre VARCHAR(45),
    unactivo BOOLEAN
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Cadena
        WHERE idCadena = unidCadena
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cadena inexistente';
    END IF;

    IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El nombre de la cadena es obligatorio';
    END IF;

    UPDATE Cadena
    SET nombre = unnombre,
        activo = unactivo
    WHERE idCadena = unidCadena;
END ##

CREATE PROCEDURE sp_crear_categoria(
    unidCadena INT,
    unnombre VARCHAR(45),
    unidCategoria INT
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Cadena
        WHERE idCadena = unidCadena
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cadena inexistente';
    END IF;

    IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El nombre de la categoria es obligatorio';
    END IF;

    INSERT INTO Categoria (idCadena, nombre, activa)
    VALUES (unidCadena, unnombre, TRUE);

    SET unidCategoria = LAST_INSERT_ID();
END ##

CREATE PROCEDURE sp_editar_categoria(
    unidCategoria INT,
    unnombre VARCHAR(45),
    unactiva BOOLEAN
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Categoria
        WHERE idCategoria = unidCategoria
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Categoria inexistente';
    END IF;

    IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El nombre de la categoria es obligatorio';
    END IF;

    UPDATE Categoria
    SET nombre = unnombre,
        activa = unactiva
    WHERE idCategoria = unidCategoria;
END ##
