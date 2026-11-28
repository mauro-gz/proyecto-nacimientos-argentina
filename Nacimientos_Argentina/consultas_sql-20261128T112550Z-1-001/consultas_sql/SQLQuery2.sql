use Nacimientos_Argentina;
ALTER TABLE Dim_Nacimientos
ALTER COLUMN tasa_bruta_nacimientos FLOAT;
/*2. Tasa Bruta de Natalidad (TBN) promedio por provincia y año*/
-- Cambia la columna 'tasa_bruta_nacimientos' a un tipo numérico.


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





