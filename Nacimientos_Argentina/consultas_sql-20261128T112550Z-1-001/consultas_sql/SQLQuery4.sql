use Nacimientos_Argentina;
/* 4
. Total de Nacimientos sumados por cada Provincia (en el período) */
SELECT
    P.provincia_nombre,
    SUM(N.nacimientos_cantidad) AS Total_Nacimientos
FROM
    Dim_Nacimientos AS N
INNER JOIN Dim_Departamentos AS D
    ON N.departamento_id = D.departamento_id
INNER JOIN Dim_Provincias AS P
    ON D.provincia_id = P.provincia_id
GROUP BY
    P.provincia_nombre
ORDER BY
    Total_Nacimientos DESC;