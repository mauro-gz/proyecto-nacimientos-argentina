use Nacimientos_Argentina;
ALTER TABLE Dim_Nacimientos
ALTER COLUMN nacimientos_cantidad INT;
/*1. Tendencia anual del total de nacimientos a nivel nacional (2012-2022)*/

SELECT
    DT.anio,
    SUM(TFN.nacimientos_cantidad) AS total_nacimientos_anual
FROM
    Dim_Nacimientos TFN
JOIN
    Dim_Tiempo DT ON TFN.anio = DT.anio
GROUP BY
    DT.anio
ORDER BY
    DT.anio;



