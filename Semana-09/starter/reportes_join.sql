-- ============================================
-- CONSULTA 1: INNER JOIN PRINCIPAL
-- ============================================

SELECT
    m.nombre AS mascota,

    a.fecha_adopcion
FROM mascotas m

INNER JOIN adopciones a
ON a.mascota_id = m.id;

-- ============================================
-- CONSULTA 2: JOIN CON TRES TABLAS
-- ============================================

SELECT
    m.nombre AS mascota,

    tm.nombre AS tipo_mascota,

    a.fecha_adopcion
FROM mascotas m

INNER JOIN tipos_mascotas tm
ON m.tipo_id = tm.id

INNER JOIN adopciones a
ON a.mascota_id = m.id;

-- ============================================
-- CONSULTA 3: LEFT JOIN
-- ============================================

SELECT
    m.nombre AS mascota,

    a.fecha_adopcion AS actividad
FROM mascotas m

LEFT JOIN adopciones a
ON a.mascota_id = m.id;

-- ============================================
-- CONSULTA 4: DETECTAR HUÉRFANOS
-- Mascotas sin adopciones
-- ============================================

SELECT
    m.nombre AS mascota_sin_adopcion
FROM mascotas m

LEFT JOIN adopciones a
ON a.mascota_id = m.id

WHERE a.id IS NULL;

-- ============================================
-- CONSULTA 5: REPORTE AGREGADO
-- ============================================

SELECT
    m.nombre AS mascota,

    COUNT(a.id) AS total_adopciones
FROM mascotas m

LEFT JOIN adopciones a
ON a.mascota_id = m.id

GROUP BY m.nombre

ORDER BY total_adopciones DESC;