-- ========================================
-- Traducción de Frases
-- Por: Juan José Pareja Ortíz
--      Juan José Serna Ramírez
-- ========================================

USE Traduccion;
GO

CREATE OR ALTER FUNCTION fTraduccionFrase
(
    @Texto NVARCHAR(MAX),
    @IdIdioma INT
)
RETURNS NVARCHAR(MAX)
AS
BEGIN
    DECLARE @Resultado NVARCHAR(MAX) = N'';

    -- Variable temporal para recorrer palabras
    DECLARE @Palabra NVARCHAR(200);
    DECLARE @PosEspacio INT;

    -- Quitar espacios iniciales y finales
    SET @Texto = LTRIM(RTRIM(@Texto));

    -- Mientras existan palabras separadas por espacio
    WHILE LEN(@Texto) > 0
    BEGIN
        SET @PosEspacio = CHARINDEX(' ', @Texto);

        IF @PosEspacio = 0
        BEGIN
            SET @Palabra = @Texto;
            SET @Texto = '';
        END
        ELSE
        BEGIN
            SET @Palabra = SUBSTRING(@Texto, 1, @PosEspacio - 1);
            SET @Texto = LTRIM(SUBSTRING(@Texto, @PosEspacio + 1, LEN(@Texto)));
        END;

        -- Buscar la traducción de la palabra en la tabla Traduccion
        DECLARE @Traduccion NVARCHAR(200);
        SELECT TOP 1 @Traduccion = T.Texto
        FROM Traduccion T
        INNER JOIN Frase F ON T.IdFrase = F.Id
        WHERE F.Texto = @Palabra AND T.IdIdioma = @IdIdioma;

        -- Si se encuentra la traducción, se usa; si no, se deja igual
        IF @Traduccion IS NULL
            SET @Traduccion = @Palabra;

        -- Concatenar al resultado
        SET @Resultado = @Resultado + @Traduccion + N' ';
    END;

    -- Quitar espacio final
    SET @Resultado = RTRIM(@Resultado);

    RETURN @Resultado;
END;
GO
