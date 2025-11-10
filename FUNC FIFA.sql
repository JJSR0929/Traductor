-- ========================================
-- Traducción de Frases
-- Por: Juan José Pareja Ortíz
--      Juan José Serna Ramírez
-- ========================================

USE FIFA_Sub20_Colombia2024;
GO

CREATE OR ALTER FUNCTION fTablaPosiciones(@IdGrupo INT)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        P.Id AS IdPais,
        P.Pais AS Equipo,
        COUNT(E.Id) AS PJ,
        SUM(CASE 
                WHEN (E.IdPais1 = P.Id AND E.Goles1 > E.Goles2)
                  OR (E.IdPais2 = P.Id AND E.Goles2 > E.Goles1)
                THEN 1 ELSE 0 END) AS PG,
        SUM(CASE WHEN E.Goles1 = E.Goles2 THEN 1 ELSE 0 END) AS PE,
        SUM(CASE 
                WHEN (E.IdPais1 = P.Id AND E.Goles1 < E.Goles2)
                  OR (E.IdPais2 = P.Id AND E.Goles2 < E.Goles1)
                THEN 1 ELSE 0 END) AS PP,
        SUM(CASE 
                WHEN E.IdPais1 = P.Id THEN E.Goles1
                WHEN E.IdPais2 = P.Id THEN E.Goles2
                ELSE 0 END) AS GF,
        SUM(CASE 
                WHEN E.IdPais1 = P.Id THEN E.Goles2
                WHEN E.IdPais2 = P.Id THEN E.Goles1
                ELSE 0 END) AS GC,
        (SUM(CASE 
                WHEN E.IdPais1 = P.Id THEN E.Goles1
                WHEN E.IdPais2 = P.Id THEN E.Goles2
                ELSE 0 END)
         - 
         SUM(CASE 
                WHEN E.IdPais1 = P.Id THEN E.Goles2
                WHEN E.IdPais2 = P.Id THEN E.Goles1
                ELSE 0 END)) AS Dif,
        (3 * SUM(CASE 
                WHEN (E.IdPais1 = P.Id AND E.Goles1 > E.Goles2)
                  OR (E.IdPais2 = P.Id AND E.Goles2 > E.Goles1)
                THEN 1 ELSE 0 END)
         + 1 * SUM(CASE WHEN E.Goles1 = E.Goles2 THEN 1 ELSE 0 END)) AS Pts
    FROM GrupoPais GP
    INNER JOIN Grupo G ON GP.IdGrupo = G.Id
    INNER JOIN Pais P ON GP.IdPais = P.Id
    INNER JOIN Campeonato C ON G.IdCampeonato = C.Id
    INNER JOIN Encuentro E ON E.IdCampeonato = C.Id
    INNER JOIN Fase F ON E.IdFase = F.Id
    WHERE G.Id = @IdGrupo
      AND F.Fase = 'Grupos'
      AND (E.IdPais1 IN (SELECT IdPais FROM GrupoPais WHERE IdGrupo = @IdGrupo)
           AND E.IdPais2 IN (SELECT IdPais FROM GrupoPais WHERE IdGrupo = @IdGrupo))
    GROUP BY P.Id, P.Pais
);
GO
