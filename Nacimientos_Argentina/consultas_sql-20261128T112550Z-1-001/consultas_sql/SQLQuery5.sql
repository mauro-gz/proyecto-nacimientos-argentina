use Nacimientos_Argentina;
 ALTER TABLE Nacimientos_Argentina.dbo.Dim_Nacimientos
 ALTER COLUMN poblacion_total BIGINT NOT NULL;
/* 5. Total de Población en todas las provincias, EXCLUYENDO (NOT IN) a las 5 con más población */
SELECT
    P.provincia_nombre,
    SUM(N.poblacion_total) AS Poblacion_Total
FROM
    Dim_Nacimientos AS N
INNER JOIN Dim_Departamentos AS D ON N.departamento_id = D.departamento_id
INNER JOIN Dim_Provincias AS P ON D.provincia_id = P.provincia_id
WHERE
    P.provincia_nombre NOT IN (
        -- Subconsulta: Encuentra las 5 provincias con más población
        SELECT TOP 5 P_TOP.provincia_nombre
        FROM Dim_Nacimientos AS N_TOP
        INNER JOIN Dim_Departamentos AS D_TOP ON N_TOP.departamento_id = D_TOP.departamento_id
        INNER JOIN Dim_Provincias AS P_TOP ON D_TOP.provincia_id = P_TOP.provincia_id
        GROUP BY P_TOP.provincia_nombre
        ORDER BY SUM(N_TOP.poblacion_total) DESC
    )
GROUP BY
    P.provincia_nombre
ORDER BY
    Poblacion_Total DESC;