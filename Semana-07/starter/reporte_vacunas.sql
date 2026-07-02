.headers on
.mode column

-- ============================================
-- VACUNAS SIN PROXIMA DOSIS
-- ============================================

SELECT
    id,
    nombre_vacuna,
    proxima_dosis
FROM vacunas
WHERE proxima_dosis IS NULL;

-- ============================================
-- COALESCE
-- ============================================

SELECT
    nombre_vacuna,

    COALESCE(proxima_dosis, 'Sin programar')
    AS proxima_dosis
FROM vacunas;
