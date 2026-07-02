.headers on
.mode column

-- ============================================
-- CONSULTA 1: SUBQUERY ESCALAR EN WHERE
-- Mascotas cuya edad supera el promedio de edad de todas las mascotas
-- (la subquery calcula el promedio dinamicamente, no un valor fijo)
-- ============================================

SELECT
    nombre,
    especie,
    edad
FROM mascotas
WHERE edad > (SELECT AVG(edad) FROM mascotas)
ORDER BY edad DESC;

-- ============================================
-- CONSULTA 2: SUBQUERY ESCALAR EN SELECT
-- Muestra la edad de cada mascota junto al promedio general,
-- para comparar visualmente cada fila contra el global
-- ============================================

SELECT
    nombre,
    especie,
    edad,

    (SELECT ROUND(AVG(edad), 1) FROM mascotas) AS promedio_general
FROM mascotas
ORDER BY edad DESC;

-- ============================================
-- CONSULTA 3: NOT EXISTS
-- Mascotas que NO tienen ninguna vacuna registrada
-- (alternativa segura a NOT IN, correlacionada con la tabla exterior)
-- ============================================

SELECT
    m.nombre,
    m.especie,
    m.estado_salud
FROM mascotas m
WHERE NOT EXISTS (
    SELECT 1
    FROM vacunas v
    WHERE v.mascota_id = m.id
);

-- ============================================
-- CONSULTA 4: TABLA DERIVADA EN FROM
-- Subquery que agrupa el costo de vacunas por mascota,
-- filtrando en la consulta exterior sobre esa metrica calculada
-- ============================================

SELECT
    resumen.mascota_id,
    resumen.total_vacunas,
    resumen.gasto_total
FROM (
    SELECT
        mascota_id,
        COUNT(*)   AS total_vacunas,
        SUM(costo) AS gasto_total
    FROM vacunas
    GROUP BY mascota_id
) AS resumen
WHERE resumen.gasto_total > 90000
ORDER BY resumen.gasto_total DESC;
