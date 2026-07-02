.headers on
.mode column

-- ============================================
-- CONSULTA 1: SELF JOIN BASICO (INNER JOIN)
-- Cada categoria (que no sea raiz) junto con su categoria padre
-- ============================================

SELECT
    hijo.nombre  AS categoria,
    padre.nombre AS categoria_padre
FROM categorias_mascotas hijo

INNER JOIN categorias_mascotas padre
ON hijo.parent_id = padre.id;

-- ============================================
-- CONSULTA 2: INCLUIR LA RAIZ (LEFT JOIN + COALESCE)
-- Igual que la anterior pero sin perder las categorias raiz
-- (Familia), que no tienen padre
-- ============================================

SELECT
    hijo.nombre AS categoria,

    COALESCE(padre.nombre, 'Categoria raiz') AS categoria_padre
FROM categorias_mascotas hijo

LEFT JOIN categorias_mascotas padre
ON hijo.parent_id = padre.id;

-- ============================================
-- CONSULTA 3: CONTAR HIJOS POR PADRE
-- Cuantas subcategorias/razas tiene cada categoria,
-- solo las que tienen al menos un hijo
-- ============================================

SELECT
    padre.nombre AS categoria_padre,

    COUNT(hijo.id) AS total_hijos
FROM categorias_mascotas padre

LEFT JOIN categorias_mascotas hijo
ON hijo.parent_id = padre.id

GROUP BY padre.nombre
HAVING COUNT(hijo.id) > 0
ORDER BY total_hijos DESC;

-- ============================================
-- CONSULTA 4: TRES NIVELES (RAZA -> GRUPO -> FAMILIA)
-- Encadena tres alias para mostrar la jerarquia completa
-- ============================================

SELECT
    raza.nombre   AS raza,

    COALESCE(grupo.nombre, 'Sin grupo') AS grupo,

    COALESCE(familia.nombre, 'Sin familia') AS familia
FROM categorias_mascotas raza

LEFT JOIN categorias_mascotas grupo
ON raza.parent_id = grupo.id

LEFT JOIN categorias_mascotas familia
ON grupo.parent_id = familia.id

ORDER BY familia, grupo, raza;
