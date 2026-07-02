-- ============================================
-- SEMANA 13 — CTEs Recursivas (PostgreSQL)
-- Jerarquia de categorias de mascotas: Familia -> Grupo -> Raza -> Linea de cria
-- ============================================

DROP TABLE IF EXISTS categorias_mascotas;

CREATE TABLE categorias_mascotas (
    id        SERIAL PRIMARY KEY,
    nombre    TEXT NOT NULL,
    parent_id INTEGER REFERENCES categorias_mascotas(id)
);

-- ============================================
-- NIVEL 0: FAMILIA (raiz, parent_id NULL)
-- ============================================

INSERT INTO categorias_mascotas (nombre, parent_id) VALUES
('Mamiferos', NULL),
('Aves', NULL),
('Reptiles y Anfibios', NULL);

-- ============================================
-- NIVEL 1: GRUPO / ESPECIE
-- ============================================

INSERT INTO categorias_mascotas (nombre, parent_id)
SELECT grupo, (SELECT id FROM categorias_mascotas WHERE nombre = familia)
FROM (VALUES
    ('Perros',          'Mamiferos'),
    ('Gatos',           'Mamiferos'),
    ('Conejos',         'Mamiferos'),
    ('Roedores',        'Mamiferos'),
    ('Equinos',         'Mamiferos'),
    ('Aves de jaula',   'Aves'),
    ('Aves rapaces',    'Aves'),
    ('Acuaticas',       'Aves'),
    ('Tortugas',        'Reptiles y Anfibios'),
    ('Serpientes',      'Reptiles y Anfibios'),
    ('Lagartos',        'Reptiles y Anfibios'),
    ('Anfibios',        'Reptiles y Anfibios')
) AS t(grupo, familia);

-- ============================================
-- NIVEL 2: RAZA
-- ============================================

INSERT INTO categorias_mascotas (nombre, parent_id)
SELECT raza, (SELECT id FROM categorias_mascotas WHERE nombre = grupo)
FROM (VALUES
    ('Labrador Retriever','Perros'),('Pastor Aleman','Perros'),('Bulldog Frances','Perros'),
    ('Bulldog Ingles','Perros'),('Poodle','Perros'),('Beagle','Perros'),
    ('Husky Siberiano','Perros'),('Golden Retriever','Perros'),('Rottweiler','Perros'),
    ('Doberman','Perros'),('Boxer','Perros'),('Chihuahua','Perros'),('Pug','Perros'),
    ('Dalmata','Perros'),('Schnauzer','Perros'),('Cocker Spaniel','Perros'),
    ('Shih Tzu','Perros'),('Yorkshire Terrier','Perros'),('Border Collie','Perros'),
    ('Gran Danes','Perros'),
    ('Siames','Gatos'),('Persa','Gatos'),('Angora Turco','Gatos'),('Bengala','Gatos'),
    ('Sphynx','Gatos'),('Maine Coon','Gatos'),('British Shorthair','Gatos'),
    ('Ragdoll','Gatos'),('Abisinio','Gatos'),('Birmano','Gatos'),('Munchkin','Gatos'),
    ('Scottish Fold','Gatos'),('Bombay','Gatos'),('Devon Rex','Gatos'),
    ('Exotico de Pelo Corto','Gatos'),
    ('Mini Lop','Conejos'),('Holandes','Conejos'),('Rex','Conejos'),
    ('Angora Ingles','Conejos'),('Cabeza de Leon','Conejos'),('Belier Frances','Conejos'),
    ('Chinchilla Gigante','Conejos'),('Mariposa','Conejos'),
    ('Hamster Sirio','Roedores'),('Hamster Ruso','Roedores'),('Cobayo Peruano','Roedores'),
    ('Chinchilla','Roedores'),('Jerbo','Roedores'),('Raton Domestico','Roedores'),
    ('Pony Shetland','Equinos'),('Caballo Criollo','Equinos'),('Mini Caballo','Equinos'),
    ('Periquito Australiano','Aves de jaula'),('Canario','Aves de jaula'),
    ('Agapornis','Aves de jaula'),('Diamante Mandarin','Aves de jaula'),
    ('Ninfa','Aves de jaula'),('Loro Amazona','Aves de jaula'),('Cacatua','Aves de jaula'),
    ('Halcon Peregrino','Aves rapaces'),('Buho Real','Aves rapaces'),('Aguila Arpia','Aves rapaces'),
    ('Pato Domestico','Acuaticas'),('Cisne Negro','Acuaticas'),('Ganso Chino','Acuaticas'),
    ('Tortuga de Tierra','Tortugas'),('Tortuga de Agua','Tortugas'),
    ('Tortuga Mora','Tortugas'),('Tortuga Rusa','Tortugas'),
    ('Boa Constrictor','Serpientes'),('Piton Real','Serpientes'),('Culebra de Maiz','Serpientes'),
    ('Iguana Verde','Lagartos'),('Gecko Leopardo','Lagartos'),
    ('Camaleon Velado','Lagartos'),('Dragon Barbudo','Lagartos'),
    ('Rana Arboricola','Anfibios'),('Salamandra','Anfibios'),('Ajolote','Anfibios')
) AS t(raza, grupo);

-- ============================================
-- NIVEL 3: LINEA DE CRIA (hojas)
-- Se generan con generate_series para llegar al minimo de 200 filas
-- exigido por la semana. Cada raza registrada recibe 2 lineas de cria.
-- ============================================

INSERT INTO categorias_mascotas (nombre, parent_id)
SELECT 'Linea de cria ' || gs || ' - ' || raza.nombre, raza.id
FROM categorias_mascotas AS raza
CROSS JOIN generate_series(1, 2) AS gs
WHERE raza.parent_id IS NOT NULL
  AND raza.id NOT IN (
        SELECT DISTINCT parent_id
        FROM categorias_mascotas
        WHERE parent_id IS NOT NULL
  );

-- Verificacion rapida del total de filas (debe ser > 200)
-- SELECT COUNT(*) FROM categorias_mascotas;
