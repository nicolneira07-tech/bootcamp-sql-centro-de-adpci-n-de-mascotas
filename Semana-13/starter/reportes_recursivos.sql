-- ============================================
-- SEMANA 13 — Reportes con CTEs Recursivas (PostgreSQL)
-- ============================================

-- ============================================
-- CONSULTA 1: ARBOL COMPLETO CON DEPTH Y PATH
-- Recorre la jerarquia desde las raices (Familia) hasta las hojas,
-- calculando el nivel de profundidad y el camino completo
-- ============================================

WITH RECURSIVE arbol AS (
    -- Caso base: las categorias raiz (Familia)
    SELECT
        id,
        nombre,
        parent_id,
        0 AS depth,
        nombre::TEXT AS path
    FROM categorias_mascotas
    WHERE parent_id IS NULL

    UNION ALL

    -- Caso recursivo: hijos de cada nodo ya visitado
    SELECT
        c.id,
        c.nombre,
        c.parent_id,
        a.depth + 1,
        a.path || ' > ' || c.nombre
    FROM categorias_mascotas c
    INNER JOIN arbol a ON c.parent_id = a.id
)
SELECT
    id,
    nombre,
    depth,
    path
FROM arbol
ORDER BY path;

-- ============================================
-- CONSULTA 2: NODOS DE UN NIVEL ESPECIFICO
-- Muestra solo las categorias del nivel 2 (Raza)
-- ============================================

WITH RECURSIVE arbol AS (
    SELECT
        id,
        nombre,
        parent_id,
        0 AS depth
    FROM categorias_mascotas
    WHERE parent_id IS NULL

    UNION ALL

    SELECT
        c.id,
        c.nombre,
        c.parent_id,
        a.depth + 1
    FROM categorias_mascotas c
    INNER JOIN arbol a ON c.parent_id = a.id
)
SELECT
    id,
    nombre,
    depth
FROM arbol
WHERE depth = 2
ORDER BY nombre;

-- ============================================
-- CONSULTA 3: HOJAS DEL ARBOL (nodos sin hijos)
-- Un nodo es hoja si ninguna otra categoria lo tiene como parent_id
-- ============================================

SELECT
    c.id,
    c.nombre
FROM categorias_mascotas c
WHERE NOT EXISTS (
    SELECT 1
    FROM categorias_mascotas hijo
    WHERE hijo.parent_id = c.id
)
ORDER BY c.nombre
LIMIT 20;
