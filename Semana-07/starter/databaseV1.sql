
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS vacunas;
DROP TABLE IF EXISTS adopciones;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS adoptantes;
DROP TABLE IF EXISTS mascotas;


-- ============================================
-- INSERTS: MASCOTAS
-- ============================================


CREATE TABLE mascotas (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    especie TEXT NOT NULL,
    raza TEXT NOT NULL,
    edad INTEGER NOT NULL CHECK(edad > 0),
    estado_salud TEXT NOT NULL,
    estado_adopcion TEXT NOT NULL DEFAULT 'Disponible',
    fecha_ingreso DATE NOT NULL
);

INSERT INTO mascotas 
(id, nombre, especie, raza, edad, estado_salud, estado_adopcion, fecha_ingreso)
VALUES
(1, 'Max', 'Perro', 'Labrador', 3, 'Saludable', 'Disponible', '2026-01-10'),
(2, 'Luna', 'Gato', 'Siames', 2, 'Saludable', 'Adoptado', '2026-01-12'),
(3, 'Rocky', 'Perro', 'Criollo', 5, 'En tratamiento', 'Disponible', '2026-01-15'),
(4, 'Milo', 'Gato', 'Persa', 1, 'Saludable', 'Disponible', '2026-01-18'),
(5, 'Toby', 'Perro', 'Pastor Aleman', 4, 'Saludable', 'Adoptado', '2026-01-20'),
(6, 'Nala', 'Gato', 'Criollo', 3, 'Saludable', 'Disponible', '2026-01-21'),
(7, 'Simba', 'Perro', 'Golden Retriever', 2, 'Saludable', 'Disponible', '2026-01-23'),
(8, 'Coco', 'Conejo', 'Mini Lop', 1, 'Saludable', 'Disponible', '2026-01-24'),
(9, 'Bobby', 'Perro', 'Bulldog', 6, 'En tratamiento', 'Disponible', '2026-01-25'),
(10, 'Mia', 'Gato', 'Angora', 2, 'Saludable', 'Adoptado', '2026-01-26'),
(11, 'Thor', 'Perro', 'Rottweiler', 5, 'Saludable', 'Disponible', '2026-01-27'),
(12, 'Kira', 'Perro', 'Husky', 3, 'Saludable', 'Disponible', '2026-01-28'),
(13, 'Pelusa', 'Gato', 'Criollo', 4, 'En tratamiento', 'Disponible', '2026-01-29'),
(14, 'Bruno', 'Perro', 'Criollo', 7, 'Saludable', 'Adoptado', '2026-01-30'),
(15, 'Canela', 'Perro', 'Beagle', 2, 'Saludable', 'Disponible', '2026-02-01'),
(16, 'Tom', 'Gato', 'Siames', 1, 'Saludable', 'Disponible', '2026-02-02'),
(17, 'Lola', 'Perro', 'Pug', 4, 'En tratamiento', 'Disponible', '2026-02-03'),
(18, 'Zeus', 'Perro', 'Doberman', 6, 'Saludable', 'Adoptado', '2026-02-04'),
(19, 'Chispa', 'Conejo', 'Holandes', 2, 'Saludable', 'Disponible', '2026-02-05'),
(20, 'Kiwi', 'Ave', 'Periquito', 1, 'Saludable', 'Disponible', '2026-02-06'),
(21, 'Firulais', 'Perro', 'Criollo', 8, 'En tratamiento', 'Disponible', '2026-02-07'),
(22, 'Misu', 'Gato', 'Persa', 5, 'Saludable', 'Disponible', '2026-02-08'),
(23, 'Rex', 'Perro', 'Pastor Belga', 3, 'Saludable', 'Disponible', '2026-02-09'),
(24, 'Daisy', 'Perro', 'Labrador', 2, 'Saludable', 'Adoptado', '2026-02-10'),
(25, 'Oreo', 'Gato', 'Criollo', 1, 'Saludable', 'Disponible', '2026-02-11'),
(26, 'Balto', 'Perro', 'Husky', 4, 'En tratamiento', 'Disponible', '2026-02-12'),
(27, 'Tina', 'Conejo', 'Cabeza de Leon', 2, 'Saludable', 'Disponible', '2026-02-13'),
(28, 'Sol', 'Ave', 'Canario', 1, 'Saludable', 'Adoptado', '2026-02-14'),
(29, 'Lucky', 'Perro', 'Criollo', 5, 'Saludable', 'Disponible', '2026-02-15'),
(30, 'Mora', 'Gato', 'Bengala', 3, 'Saludable', 'Disponible', '2026-02-16');


-- ============================================
-- INSERTS: ADOPTANTES
-- ============================================

CREATE TABLE adoptantes (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    telefono TEXT NOT NULL,
    correo TEXT UNIQUE NOT NULL,
    direccion TEXT NOT NULL,
    fecha_registro DATE NOT NULL
);

INSERT INTO adoptantes
(id, nombre, apellido, telefono, correo, direccion, fecha_registro)
VALUES
(1, 'Juan', 'Perez', '3001112233', 'juan@email.com', 'Bogota', '2026-01-10'),
(2, 'Maria', 'Lopez', '3002223344', 'maria@email.com', 'Soacha', '2026-01-15'),
(3, 'Carlos', 'Ramirez', '3003334455', 'carlos@email.com', 'Chia', '2026-01-18'),
(4, 'Laura', 'Gomez', '3004445566', 'laura@email.com', 'Bogota', '2026-01-20'),
(5, 'Andres', 'Torres', '3005556677', 'andres@email.com', 'Cajica', '2026-01-25'),
(6, 'Camila', 'Rojas', '3006667788', 'camila@email.com', 'Bogota', '2026-01-27'),
(7, 'Felipe', 'Diaz', '3007778899', 'felipe@email.com', 'Madrid', '2026-01-29'),
(8, 'Paula', 'Castro', '3008889900', 'paula@email.com', 'Funza', '2026-02-01'),
(9, 'Daniel', 'Martinez', '3009990011', 'daniel@email.com', 'Mosquera', '2026-02-03'),
(10, 'Valentina', 'Suarez', '3010001122', 'valentina@email.com', 'Bogota', '2026-02-05');

-- ============================================
-- INSERTS: EMPLEADOS
-- ============================================

CREATE TABLE empleados (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    cargo TEXT NOT NULL,
    telefono TEXT NOT NULL,
    correo TEXT UNIQUE NOT NULL,
    fecha_contratacion DATE NOT NULL
);

INSERT INTO empleados
(id, nombre, cargo, telefono, correo, fecha_contratacion)
VALUES
(1, 'Ana Torres', 'Veterinaria', '3101112233', 'ana@adopcion.com', '2025-05-10'),
(2, 'Pedro Ruiz', 'Auxiliar', '3102223344', 'pedro@adopcion.com', '2025-06-15'),
(3, 'Sofia Diaz', 'Recepcionista', '3103334455', 'sofia@adopcion.com', '2025-07-20'),
(4, 'Miguel Castro', 'Veterinario', '3104445566', 'miguel@adopcion.com', '2025-08-01'),
(5, 'Luisa Moreno', 'Cuidadora', '3105556677', 'luisa@adopcion.com', '2025-09-10');

-- ============================================
-- INSERTS: VACUNAS
-- ============================================

CREATE TABLE vacunas (
    id INTEGER PRIMARY KEY,
    mascota_id INTEGER NOT NULL,
    nombre_vacuna TEXT NOT NULL,
    fecha_aplicacion DATE NOT NULL,
    proxima_dosis DATE,

    FOREIGN KEY (mascota_id) REFERENCES mascotas(id)
);

INSERT INTO vacunas
(id, mascota_id, nombre_vacuna, fecha_aplicacion, proxima_dosis)
VALUES
(1, 1, 'Rabia', '2026-01-12', '2027-01-12'),
(2, 2, 'Triple Felina', '2026-01-14', '2027-01-14'),
(3, 3, 'Rabia', '2026-01-18', NULL),
(4, 5, 'Moquillo', '2026-01-22', NULL),
(5, 7, 'Parvovirus', '2026-01-25', '2027-01-25'),
(6, 9, 'Rabia', '2026-01-28', '2027-01-28'),
(7, 12, 'Moquillo', '2026-02-01', NULL),
(8, 15, 'Parvovirus', '2026-02-03', NULL),
(9, 18, 'Rabia', '2026-02-06', '2027-02-06'),
(10, 22, 'Triple Felina', '2026-02-08', '2027-02-08');

-- ============================================
-- INSERTS: ADOPCIONES
-- ============================================

CREATE TABLE adopciones (
    id INTEGER PRIMARY KEY,
    mascota_id INTEGER NOT NULL,
    adoptante_id INTEGER NOT NULL,
    fecha_adopcion DATE NOT NULL,
    estado TEXT NOT NULL,

    FOREIGN KEY (mascota_id) REFERENCES mascotas(id),
    FOREIGN KEY (adoptante_id) REFERENCES adoptantes(id)
);

INSERT INTO adopciones
(id, mascota_id, adoptante_id, fecha_adopcion, estado)
VALUES
(1, 2, 1, '2026-02-01', 'Finalizada'),
(2, 5, 2, '2026-02-03', 'Finalizada'),
(3, 10, 3, '2026-02-05', 'Pendiente'),
(4, 14, 4, '2026-02-07', 'Finalizada'),
(5, 18, 5, '2026-02-09', 'Finalizada'),
(6, 24, 6, '2026-02-11', 'Pendiente'),
(7, 28, 7, '2026-02-13', 'Finalizada');