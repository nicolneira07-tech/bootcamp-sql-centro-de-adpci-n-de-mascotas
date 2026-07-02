.headers on
.mode column

-- ============================================
-- CONSULTA 1: CTE SIMPLE + CASE WHEN
-- El CTE filtra las mascotas disponibles para adopcion.
-- La consulta principal las clasifica por rango de edad.
-- ============================================

WITH disponibles AS (
    SELECT
        nombre,
        especie,
        edad
    FROM mascotas
    WHERE estado_adopcion = 'Disponible'
)
SELECT
    nombre,
    especie,
    edad,

    CASE
        WHEN edad <= 1 THEN 'Cachorro/Cria'
        WHEN edad BETWEEN 2 AND 5 THEN 'Adulto joven'
        ELSE 'Senior'
    END AS categoria_edad
FROM disponibles
ORDER BY edad DESC;

-- ============================================
-- CONSULTA 2: DOS CTES ENCADENADOS
-- Primer CTE: calcula el gasto total en vacunas por mascota.
-- Segundo CTE: filtra las mascotas cuyo gasto supera un umbral.
-- Consulta final: junta con mascotas para mostrar el detalle.
-- ============================================

WITH gasto_por_mascota AS (
    SELECT
        mascota_id,
        SUM(costo) AS gasto_total
    FROM vacunas
    GROUP BY mascota_id
),
mascotas_alto_gasto AS (
    SELECT
        mascota_id,
        gasto_total
    FROM gasto_por_mascota
    WHERE gasto_total > 100000
)
SELECT
    m.nombre,
    m.especie,
    ag.gasto_total
FROM mascotas_alto_gasto ag

INNER JOIN mascotas m
ON m.id = ag.mascota_id

ORDER BY ag.gasto_total DESC;

-- ============================================
-- CONSULTA 3: CTE + CASE WHEN + AGREGACION CONDICIONAL
-- El CTE combina mascotas con adopciones (LEFT JOIN).
-- La consulta principal cuenta, por especie, cuantas mascotas
-- estan adoptadas vs. disponibles usando COUNT(CASE WHEN ...).
-- ============================================

WITH mascotas_con_estado AS (
    SELECT
        m.especie,
        m.id,
        CASE
            WHEN a.id IS NOT NULL THEN 'Adoptada'
            ELSE 'Sin adopcion'
        END AS situacion
    FROM mascotas m

    LEFT JOIN adopciones a
    ON a.mascota_id = m.id
)
SELECT
    especie,

    COUNT(CASE WHEN situacion = 'Adoptada'     THEN 1 END) AS total_adoptadas,
    COUNT(CASE WHEN situacion = 'Sin adopcion' THEN 1 END) AS total_sin_adopcion
FROM mascotas_con_estado
GROUP BY especie
ORDER BY total_adoptadas DESC;
