-- ============================================
-- SEMANA 15 — Reportes de Navegacion Temporal y Vistas (PostgreSQL)
-- ============================================

-- ============================================
-- CONSULTA 1: LAG() / LEAD() sobre la vista mensual
-- Compara el total de cada mes contra el mes anterior y el siguiente,
-- y calcula la variacion (delta) mes a mes
-- ============================================

SELECT
    mes,
    total_adopciones,

    LAG(total_adopciones) OVER (ORDER BY mes)  AS mes_anterior,
    LEAD(total_adopciones) OVER (ORDER BY mes) AS mes_siguiente,

    total_adopciones - LAG(total_adopciones) OVER (ORDER BY mes) AS delta_vs_mes_anterior
FROM vista_adopciones_mensuales
ORDER BY mes;

-- ============================================
-- CONSULTA 2: FIRST_VALUE() / LAST_VALUE()
-- Muestra, junto a cada mes, el primer y el ultimo mes registrado
-- (frame explicito para que LAST_VALUE considere toda la ventana)
-- ============================================

SELECT
    mes,
    total_adopciones,

    FIRST_VALUE(total_adopciones) OVER (
        ORDER BY mes
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS total_primer_mes,

    LAST_VALUE(total_adopciones) OVER (
        ORDER BY mes
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS total_ultimo_mes
FROM vista_adopciones_mensuales
ORDER BY mes;

-- ============================================
-- CONSULTA 3: VISTA CONSULTADA CON WHERE
-- Filtra la vista para mostrar solo los meses con adopciones
-- por encima del promedio historico
-- ============================================

SELECT
    mes,
    total_adopciones
FROM vista_adopciones_mensuales
WHERE total_adopciones > (
    SELECT AVG(total_adopciones) FROM vista_adopciones_mensuales
)
ORDER BY total_adopciones DESC;
