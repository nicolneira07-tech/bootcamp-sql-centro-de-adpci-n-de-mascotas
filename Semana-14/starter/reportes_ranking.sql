-- ============================================
-- SEMANA 14 — Reportes de Ranking con Window Functions (PostgreSQL)
-- ============================================

-- ============================================
-- CONSULTA 1: ROW_NUMBER()
-- Numera cada mascota dentro de su especie ordenada por visitas,
-- sin repetir numero aunque existan empates (a diferencia de RANK)
-- ============================================

SELECT
    id,
    nombre,
    especie,
    visitas_potenciales,

    ROW_NUMBER() OVER (
        PARTITION BY especie
        ORDER BY visitas_potenciales DESC, id
    ) AS posicion
FROM mascotas
ORDER BY especie, posicion
LIMIT 20;

-- ============================================
-- CONSULTA 2: RANK() vs DENSE_RANK()
-- Compara ambas funciones sobre la misma columna con empates:
-- RANK() deja huecos tras un empate, DENSE_RANK() no
-- ============================================

SELECT
    id,
    nombre,
    especie,
    visitas_potenciales,

    RANK() OVER (
        PARTITION BY especie
        ORDER BY visitas_potenciales DESC
    ) AS ranking,

    DENSE_RANK() OVER (
        PARTITION BY especie
        ORDER BY visitas_potenciales DESC
    ) AS ranking_denso
FROM mascotas
ORDER BY especie, ranking
LIMIT 20;

-- ============================================
-- CONSULTA 3: TOP-3 POR ESPECIE (CTE + Window Function)
-- El CTE calcula el ranking por especie; la consulta externa
-- filtra solo las 3 mascotas mas visitadas de cada una
-- ============================================

WITH ranking_por_especie AS (
    SELECT
        id,
        nombre,
        especie,
        visitas_potenciales,
        DENSE_RANK() OVER (
            PARTITION BY especie
            ORDER BY visitas_potenciales DESC
        ) AS posicion
    FROM mascotas
)
SELECT
    especie,
    nombre,
    visitas_potenciales,
    posicion
FROM ranking_por_especie
WHERE posicion <= 3
ORDER BY especie, posicion;
