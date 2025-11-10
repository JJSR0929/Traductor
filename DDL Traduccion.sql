-- ========================================
-- DDL Traduccion.sql
-- Modelo: Traducción de Frases
-- Por: Juan José Pareja Ortíz
--      Juan José Serna Ramírez
-- ========================================

IF DB_ID('Traduccion') IS NULL
    CREATE DATABASE Traduccion;
GO

USE Traduccion;
GO


-- TABLA: Idioma
CREATE TABLE Idioma (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Idioma NVARCHAR(100) NOT NULL UNIQUE
);
GO

-- TABLA: Frase
CREATE TABLE Frase (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Texto NVARCHAR(MAX) NOT NULL
);
GO

-- TABLA: Traduccion
CREATE TABLE Traduccion (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    IdFrase INT NOT NULL,
    IdIdioma INT NOT NULL,
    Texto NVARCHAR(MAX) NOT NULL,
    Audio NVARCHAR(255) NULL,
    CONSTRAINT FK_Traduccion_Frase FOREIGN KEY (IdFrase)
        REFERENCES Frase(Id),
    CONSTRAINT FK_Traduccion_Idioma FOREIGN KEY (IdIdioma)
        REFERENCES Idioma(Id)
);
GO

-- FIN DEL SCRIPT
PRINT 'Base de datos Traduccion creada correctamente.';
