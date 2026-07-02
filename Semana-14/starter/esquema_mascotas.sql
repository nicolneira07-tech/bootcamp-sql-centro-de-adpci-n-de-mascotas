-- ============================================
-- SEMANA 14 — Window Functions: Ranking (PostgreSQL)
-- Tabla principal: mascotas (200 filas, con empates reales
-- en "visitas_potenciales" para que RANK/DENSE_RANK tengan sentido)
-- ============================================

DROP TABLE IF EXISTS mascotas;

CREATE TABLE mascotas (
    id                  SERIAL PRIMARY KEY,
    nombre              TEXT NOT NULL,
    especie             TEXT NOT NULL,
    raza                TEXT NOT NULL,
    edad                INTEGER NOT NULL CHECK (edad > 0),
    fecha_ingreso       DATE NOT NULL,
    visitas_potenciales INTEGER NOT NULL DEFAULT 0
);

-- 200 filas generadas con generate_series.
-- "visitas_potenciales" usa modulo 9 a proposito: garantiza que,
-- dentro de cada especie, muchas mascotas compartan el mismo valor
-- (empates reales para RANK/DENSE_RANK).
INSERT INTO mascotas (nombre, especie, raza, edad, fecha_ingreso, visitas_potenciales)
SELECT
    (ARRAY['Max','Luna','Rocky','Milo','Toby','Nala','Simba','Coco','Bobby','Mia',
           'Thor','Kira','Pelusa','Bruno','Canela','Tom','Lola','Zeus','Chispa','Kiwi',
           'Firulais','Misu','Rex','Daisy','Oreo','Balto','Tina','Sol','Lucky','Mora',
           'Rufo','Nina','Duque','Perla','Rambo','Estrella','Bongo','Maya','Otto','Frida'
    ])[1 + (g % 40)] AS nombre,

    (ARRAY['Perro','Gato','Conejo','Ave'])[1 + (g % 4)] AS especie,

    CASE (g % 4)
        WHEN 0 THEN (ARRAY['Labrador','Criollo','Pastor Aleman','Golden Retriever','Beagle'])[1 + (g % 5)]
        WHEN 1 THEN (ARRAY['Siames','Persa','Criollo','Bengala','Angora'])[1 + (g % 5)]
        WHEN 2 THEN (ARRAY['Mini Lop','Holandes','Rex','Cabeza de Leon'])[1 + (g % 4)]
        ELSE        (ARRAY['Periquito','Canario','Agapornis'])[1 + (g % 3)]
    END AS raza,

    1 + (g % 12) AS edad,

    (DATE '2024-01-01' + ((g * 5) || ' days')::INTERVAL)::DATE AS fecha_ingreso,

    g % 9 AS visitas_potenciales
FROM generate_series(1, 200) AS g;

-- Verificacion rapida (debe dar 200):
-- SELECT COUNT(*) FROM mascotas;
