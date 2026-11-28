USE Nacimientos_Argentina;

/* 3. Departamentos con la Tasa Bruta de Natalidad (TBN) más alta */
SELECT TOP 5
    D.departamento_nombre,
    AVG(N.tasa_bruta_nacimientos) AS TBN_Promedio
FROM
    Dim_Nacimientos AS N
INNER JOIN Dim_Departamentos AS D
    ON N.departamento_id = D.departamento_id
GROUP BY
    D.departamento_nombre
ORDER BY
    TBN_Promedio DESC;