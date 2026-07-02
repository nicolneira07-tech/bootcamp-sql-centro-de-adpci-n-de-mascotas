-- ============================================
-- REPORTES (SELECT)
-- ============================================

-- REPORTE 1
-- Totales globales

SELECT
    COUNT(*) AS total_vacunas,
    SUM(costo) AS suma_costos,
    AVG(costo) AS promedio_costos
FROM vacunas;

-- ============================================

-- REPORTE 2
-- Totales por categoría de vacuna

SELECT
    nombre_vacuna,

    COUNT(*) AS total_vacunas,

    AVG(costo) AS promedio_costo
FROM vacunas
WHERE activa = 1
GROUP BY nombre_vacuna
ORDER BY total_vacunas DESC;

-- ============================================

-- REPORTE 3
-- HAVING

SELECT
    nombre_vacuna,

    COUNT(*) AS total
FROM vacunas
GROUP BY nombre_vacuna
HAVING COUNT(*) > 1;

-- ============================================

-- REPORTE 4
-- NULL y COALESCE

SELECT
    nombre_vacuna,

    COALESCE(observaciones, 'Sin observaciones')
    AS observaciones
FROM vacunas
WHERE observaciones IS NULL;

-- ============================================

-- REPORTE 5
-- BETWEEN + ORDER BY + LIMIT

SELECT
    nombre_vacuna,

    costo
FROM vacunas
WHERE costo BETWEEN 90000 AND 120000
AND activa = 1
ORDER BY costo DESC
LIMIT 5;

-- ============================================

-- REPORTE 6
-- LIKE

SELECT
    nombre,
    especie
FROM mascotas
WHERE nombre LIKE 'M%';

-- ============================================

-- REPORTE 7
-- IN

SELECT
    nombre,
    especie,
    edad
FROM mascotas
WHERE especie IN ('Perro', 'Gato');