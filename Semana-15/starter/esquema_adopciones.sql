-- ============================================
-- SEMANA 15 — Window Functions de Navegacion y Vistas (PostgreSQL)
-- Tabla principal: adopciones (200 filas, fechas distribuidas
-- en mas de 12 meses para que LAG/LEAD muestren tendencia real)
-- ============================================

DROP TABLE IF EXISTS adopciones;

CREATE TABLE adopciones (
    id              SERIAL PRIMARY KEY,
    mascota_id      INTEGER NOT NULL,
    adoptante_id    INTEGER NOT NULL,
    fecha_adopcion  DATE NOT NULL,
    estado          TEXT NOT NULL DEFAULT 'Finalizada'
);

-- 200 filas repartidas cada ~3 dias desde 2024-06-01, lo que cubre
-- unos 20 meses de historia (bastante mas que el minimo de 12).
INSERT INTO adopciones (mascota_id, adoptante_id, fecha_adopcion, estado)
SELECT
    1 + (g % 80)  AS mascota_id,
    1 + (g % 30)  AS adoptante_id,
    (DATE '2024-06-01' + (g * 3 || ' days')::INTERVAL)::DATE AS fecha_adopcion,
    CASE WHEN g % 10 = 0 THEN 'Cancelada' ELSE 'Finalizada' END AS estado
FROM generate_series(1, 200) AS g;

-- ============================================
-- VISTA: total de adopciones finalizadas por mes
-- Encapsula la agregacion para reutilizarla en varios reportes
-- ============================================

DROP VIEW IF EXISTS vista_adopciones_mensuales;

CREATE VIEW vista_adopciones_mensuales AS
SELECT
    DATE_TRUNC('month', fecha_adopcion)::DATE AS mes,
    COUNT(*) AS total_adopciones
FROM adopciones
WHERE estado = 'Finalizada'
GROUP BY DATE_TRUNC('month', fecha_adopcion)
ORDER BY mes;

-- Verificacion rapida (debe dar 200 y >= 12 meses distintos):
-- SELECT COUNT(*) FROM adopciones;
-- SELECT COUNT(*) FROM vista_adopciones_mensuales;
