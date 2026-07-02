PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS vacunas;
DROP TABLE IF EXISTS adopciones;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS adoptantes;
DROP TABLE IF EXISTS mascotas;
DROP TABLE IF EXISTS tipos_mascotas;

-- ============================================
-- TABLA: TIPOS DE MASCOTAS
-- ============================================

CREATE TABLE tipos_mascotas (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL UNIQUE
);

INSERT INTO tipos_mascotas (id, nombre) VALUES
(1, 'Perro'),
(2, 'Gato'),
(3, 'Conejo'),
(4, 'Ave');

-- ============================================
-- TABLA: MASCOTAS (80 filas)
-- ============================================

CREATE TABLE mascotas (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    especie TEXT NOT NULL,
    raza TEXT NOT NULL,
    edad INTEGER NOT NULL CHECK(edad > 0),
    estado_salud TEXT NOT NULL,
    estado_adopcion TEXT NOT NULL DEFAULT 'Disponible',
    fecha_ingreso DATE NOT NULL,
    tipo_id INTEGER,

    FOREIGN KEY (tipo_id) REFERENCES tipos_mascotas(id)
);

INSERT INTO mascotas
(id, nombre, especie, raza, edad, estado_salud, estado_adopcion, fecha_ingreso, tipo_id)
VALUES
(1, 'Max', 'Gato', 'Britanico', 4, 'Saludable', 'Disponible', '2025-10-03', 2),
(2, 'Luna', 'Gato', 'Bengala', 9, 'Saludable', 'Adoptado', '2025-10-05', 2),
(3, 'Rocky', 'Perro', 'Dalmata', 1, 'Saludable', 'En proceso', '2025-10-06', 1),
(4, 'Milo', 'Gato', 'Maine Coon', 7, 'Saludable', 'Disponible', '2025-10-07', 2),
(5, 'Toby', 'Perro', 'Schnauzer', 6, 'Saludable', 'Adoptado', '2025-10-09', 1),
(6, 'Nala', 'Gato', 'Sphynx', 8, 'Saludable', 'Disponible', '2025-10-10', 2),
(7, 'Simba', 'Perro', 'Golden Retriever', 9, 'En tratamiento', 'Disponible', '2025-10-12', 1),
(8, 'Coco', 'Gato', 'Sphynx', 6, 'Saludable', 'Disponible', '2025-10-14', 2),
(9, 'Bobby', 'Gato', 'Persa', 1, 'Convaleciente', 'Disponible', '2025-10-15', 2),
(10, 'Mia', 'Perro', 'Pastor Belga', 3, 'Convaleciente', 'Adoptado', '2025-10-17', 1),
(11, 'Thor', 'Perro', 'Doberman', 2, 'Saludable', 'Disponible', '2025-10-19', 1),
(12, 'Kira', 'Conejo', 'Rex', 5, 'En tratamiento', 'En proceso', '2025-10-20', 3),
(13, 'Pelusa', 'Gato', 'Persa', 9, 'Convaleciente', 'Disponible', '2025-10-22', 2),
(14, 'Bruno', 'Perro', 'Criollo', 5, 'Saludable', 'Disponible', '2025-10-24', 1),
(15, 'Canela', 'Gato', 'Siames', 5, 'En tratamiento', 'En proceso', '2025-10-25', 2),
(16, 'Tom', 'Gato', 'Britanico', 2, 'Convaleciente', 'Adoptado', '2025-10-27', 2),
(17, 'Lola', 'Perro', 'Dalmata', 9, 'En tratamiento', 'Disponible', '2025-10-28', 1),
(18, 'Zeus', 'Gato', 'Maine Coon', 3, 'En tratamiento', 'En proceso', '2025-11-01', 2),
(19, 'Chispa', 'Ave', 'Agapornis', 6, 'Saludable', 'Disponible', '2025-11-02', 4),
(20, 'Kiwi', 'Perro', 'Schnauzer', 6, 'Convaleciente', 'En proceso', '2025-11-04', 1),
(21, 'Firulais', 'Conejo', 'Holandes', 1, 'Saludable', 'Adoptado', '2025-11-05', 3),
(22, 'Misu', 'Gato', 'Persa', 8, 'Convaleciente', 'Disponible', '2025-11-06', 2),
(23, 'Rex', 'Perro', 'Pastor Aleman', 8, 'En tratamiento', 'Disponible', '2025-11-08', 1),
(24, 'Daisy', 'Conejo', 'Rex', 7, 'Saludable', 'Adoptado', '2025-11-09', 3),
(25, 'Oreo', 'Perro', 'Chihuahua', 5, 'Saludable', 'Adoptado', '2025-11-11', 1),
(26, 'Balto', 'Perro', 'Beagle', 9, 'Saludable', 'Disponible', '2025-11-12', 1),
(27, 'Tina', 'Gato', 'Angora', 2, 'Saludable', 'Disponible', '2025-11-13', 2),
(28, 'Sol', 'Gato', 'Angora', 1, 'Saludable', 'Adoptado', '2025-11-14', 2),
(29, 'Lucky', 'Perro', 'Golden Retriever', 2, 'Saludable', 'En proceso', '2025-11-16', 1),
(30, 'Mora', 'Gato', 'Persa', 9, 'Saludable', 'Disponible', '2025-11-18', 2),
(31, 'Rufo', 'Perro', 'Golden Retriever', 9, 'Saludable', 'Adoptado', '2025-11-20', 1),
(32, 'Nina', 'Perro', 'Golden Retriever', 8, 'Convaleciente', 'Disponible', '2025-11-21', 1),
(33, 'Duque', 'Conejo', 'Mini Lop', 2, 'En observacion', 'Disponible', '2025-11-23', 3),
(34, 'Perla', 'Perro', 'Husky', 7, 'Saludable', 'En proceso', '2025-11-24', 1),
(35, 'Rambo', 'Perro', 'Pastor Belga', 2, 'Saludable', 'Disponible', '2025-11-26', 1),
(36, 'Estrella', 'Perro', 'Boxer', 2, 'Saludable', 'Disponible', '2025-11-27', 1),
(37, 'Bongo', 'Perro', 'Pug', 8, 'Saludable', 'Disponible', '2025-11-28', 1),
(38, 'Maya', 'Gato', 'Bengala', 8, 'Saludable', 'En proceso', '2025-12-01', 2),
(39, 'Otto', 'Perro', 'Beagle', 9, 'Saludable', 'Disponible', '2025-12-02', 1),
(40, 'Frida', 'Perro', 'Criollo', 4, 'Saludable', 'Disponible', '2025-12-04', 1),
(41, 'Zulu', 'Perro', 'Beagle', 4, 'Convaleciente', 'Disponible', '2025-12-05', 1),
(42, 'Pipa', 'Gato', 'Criollo', 7, 'Saludable', 'Disponible', '2025-12-07', 2),
(43, 'Bimbo', 'Conejo', 'Angora', 5, 'Saludable', 'Adoptado', '2025-12-09', 3),
(44, 'Gala', 'Perro', 'Pastor Aleman', 4, 'Saludable', 'Disponible', '2025-12-10', 1),
(45, 'Trufa', 'Gato', 'Britanico', 1, 'En observacion', 'Disponible', '2025-12-11', 2),
(46, 'Copito', 'Perro', 'Labrador', 8, 'En tratamiento', 'En proceso', '2025-12-12', 1),
(47, 'Nube', 'Conejo', 'Mini Lop', 9, 'Saludable', 'En proceso', '2025-12-13', 3),
(48, 'Bono', 'Gato', 'Persa', 2, 'En observacion', 'En proceso', '2025-12-14', 2),
(49, 'Kali', 'Perro', 'Husky', 2, 'En tratamiento', 'Disponible', '2025-12-15', 1),
(50, 'Draco', 'Gato', 'Persa', 7, 'En observacion', 'Adoptado', '2025-12-17', 2),
(51, 'Fiona', 'Perro', 'Schnauzer', 5, 'Saludable', 'Adoptado', '2025-12-19', 1),
(52, 'Yuki', 'Gato', 'Angora', 5, 'Saludable', 'Disponible', '2025-12-21', 2),
(53, 'Bruna', 'Conejo', 'Angora', 6, 'Convaleciente', 'Disponible', '2025-12-22', 3),
(54, 'Titan', 'Perro', 'Beagle', 2, 'Saludable', 'Adoptado', '2025-12-23', 1),
(55, 'Willow', 'Ave', 'Agapornis', 5, 'Saludable', 'Disponible', '2025-12-24', 4),
(56, 'Buddy', 'Ave', 'Canario', 6, 'Saludable', 'Disponible', '2025-12-26', 4),
(57, 'Ares', 'Perro', 'Dalmata', 9, 'En observacion', 'Disponible', '2025-12-27', 1),
(58, 'Nube2', 'Perro', 'Pastor Belga', 9, 'Saludable', 'Adoptado', '2025-12-28', 1),
(59, 'Rocco', 'Gato', 'Criollo', 5, 'Saludable', 'Disponible', '2026-01-01', 2),
(60, 'Sasha', 'Gato', 'Bengala', 5, 'En tratamiento', 'Disponible', '2026-01-03', 2),
(61, 'Loki', 'Gato', 'Angora', 5, 'En tratamiento', 'Disponible', '2026-01-05', 2),
(62, 'Freya', 'Perro', 'Schnauzer', 1, 'Saludable', 'Adoptado', '2026-01-07', 1),
(63, 'Rayo', 'Ave', 'Cacatua', 1, 'Saludable', 'Disponible', '2026-01-08', 4),
(64, 'Estela', 'Conejo', 'Cabeza de Leon', 3, 'En observacion', 'Disponible', '2026-01-10', 3),
(65, 'Diesel', 'Gato', 'Britanico', 1, 'Saludable', 'Disponible', '2026-01-11', 2),
(66, 'Cleo', 'Perro', 'Pug', 1, 'Convaleciente', 'Disponible', '2026-01-12', 1),
(67, 'Baloo', 'Perro', 'Husky', 3, 'Saludable', 'Disponible', '2026-01-14', 1),
(68, 'Ginger', 'Conejo', 'Mini Lop', 6, 'Saludable', 'Adoptado', '2026-01-15', 3),
(69, 'Nano', 'Ave', 'Periquito', 6, 'Convaleciente', 'Adoptado', '2026-01-17', 4),
(70, 'Sami', 'Perro', 'Doberman', 3, 'Saludable', 'En proceso', '2026-01-18', 1),
(71, 'Vito', 'Gato', 'Criollo', 7, 'Saludable', 'Disponible', '2026-01-20', 2),
(72, 'Momo', 'Perro', 'Boxer', 7, 'Convaleciente', 'Adoptado', '2026-01-21', 1),
(73, 'Pika', 'Conejo', 'Cabeza de Leon', 3, 'Convaleciente', 'Adoptado', '2026-01-22', 3),
(74, 'Lulu', 'Perro', 'Husky', 1, 'Convaleciente', 'Disponible', '2026-01-23', 1),
(75, 'Toto', 'Perro', 'Golden Retriever', 8, 'Saludable', 'Disponible', '2026-01-24', 1),
(76, 'Kimba', 'Perro', 'Golden Retriever', 1, 'En observacion', 'Disponible', '2026-01-26', 1),
(77, 'Bella', 'Perro', 'Rottweiler', 5, 'Convaleciente', 'Disponible', '2026-01-28', 1),
(78, 'Rio', 'Perro', 'Rottweiler', 9, 'Saludable', 'Adoptado', '2026-02-02', 1),
(79, 'Neo', 'Perro', 'Labrador', 2, 'Saludable', 'Disponible', '2026-02-04', 1),
(80, 'Alma', 'Perro', 'Labrador', 2, 'En tratamiento', 'Disponible', '2026-02-06', 1);

-- ============================================
-- TABLA: ADOPTANTES (20 filas)
-- ============================================

CREATE TABLE adoptantes (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    telefono TEXT NOT NULL UNIQUE,
    correo TEXT UNIQUE NOT NULL,
    direccion TEXT NOT NULL,
    fecha_registro DATE NOT NULL
);

INSERT INTO adoptantes
(id, nombre, apellido, telefono, correo, direccion, fecha_registro)
VALUES
(1, 'Juan', 'Perez', '3010000137', 'juan.perez@email.com', 'Soacha', '2026-01-02'),
(2, 'Maria', 'Lopez', '3010000274', 'maria.lopez@email.com', 'Chia', '2026-01-03'),
(3, 'Carlos', 'Ramirez', '3010000411', 'carlos.ramirez@email.com', 'Cajica', '2026-01-04'),
(4, 'Laura', 'Gomez', '3010000548', 'laura.gomez@email.com', 'Madrid', '2026-01-05'),
(5, 'Andres', 'Torres', '3010000685', 'andres.torres@email.com', 'Funza', '2026-01-06'),
(6, 'Camila', 'Rojas', '3010000822', 'camila.rojas@email.com', 'Mosquera', '2026-01-07'),
(7, 'Felipe', 'Diaz', '3010000959', 'felipe.diaz@email.com', 'Zipaquira', '2026-01-08'),
(8, 'Paula', 'Castro', '3010001096', 'paula.castro@email.com', 'Facatativa', '2026-01-09'),
(9, 'Daniel', 'Martinez', '3010001233', 'daniel.martinez@email.com', 'Cota', '2026-01-10'),
(10, 'Valentina', 'Suarez', '3010001370', 'valentina.suarez@email.com', 'Bogota', '2026-01-11'),
(11, 'Julian', 'Herrera', '3010001507', 'julian.herrera@email.com', 'Soacha', '2026-01-12'),
(12, 'Natalia', 'Vargas', '3010001644', 'natalia.vargas@email.com', 'Chia', '2026-01-13'),
(13, 'Esteban', 'Moreno', '3010001781', 'esteban.moreno@email.com', 'Cajica', '2026-01-14'),
(14, 'Diana', 'Cordoba', '3010001918', 'diana.cordoba@email.com', 'Madrid', '2026-01-15'),
(15, 'Sebastian', 'Nino', '3010002055', 'sebastian.nino@email.com', 'Funza', '2026-01-16'),
(16, 'Mariana', 'Salazar', '3010002192', 'mariana.salazar@email.com', 'Mosquera', '2026-01-17'),
(17, 'Ricardo', 'Pena', '3010002329', 'ricardo.pena@email.com', 'Zipaquira', '2026-01-18'),
(18, 'Adriana', 'Bermudez', '3010002466', 'adriana.bermudez@email.com', 'Facatativa', '2026-01-19'),
(19, 'Oscar', 'Cuervo', '3010002603', 'oscar.cuervo@email.com', 'Cota', '2026-01-20'),
(20, 'Lorena', 'Aguirre', '3010002740', 'lorena.aguirre@email.com', 'Bogota', '2026-01-21');

-- ============================================
-- TABLA: EMPLEADOS (20 filas)
-- ============================================

CREATE TABLE empleados (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    cargo TEXT NOT NULL,
    telefono TEXT NOT NULL UNIQUE,
    correo TEXT UNIQUE NOT NULL,
    fecha_contratacion DATE NOT NULL
);

INSERT INTO empleados
(id, nombre, cargo, telefono, correo, fecha_contratacion)
VALUES
(1, 'Ana Torres', 'Auxiliar', '3110000151', 'ana.torres@adopcion.com', '2025-02-02'),
(2, 'Pedro Ruiz', 'Recepcionista', '3110000302', 'pedro.ruiz@adopcion.com', '2025-03-03'),
(3, 'Sofia Diaz', 'Veterinario', '3110000453', 'sofia.diaz@adopcion.com', '2025-04-04'),
(4, 'Miguel Castro', 'Cuidadora', '3110000604', 'miguel.castro@adopcion.com', '2025-05-05'),
(5, 'Luisa Moreno', 'Veterinaria', '3110000755', 'luisa.moreno@adopcion.com', '2025-06-06'),
(6, 'Jorge Salinas', 'Auxiliar', '3110000906', 'jorge.salinas@adopcion.com', '2025-07-07'),
(7, 'Carolina Vargas', 'Recepcionista', '3110001057', 'carolina.vargas@adopcion.com', '2025-08-08'),
(8, 'Diego Herrera', 'Veterinario', '3110001208', 'diego.herrera@adopcion.com', '2025-09-09'),
(9, 'Natalia Rios', 'Cuidadora', '3110001359', 'natalia.rios@adopcion.com', '2025-10-10'),
(10, 'Andres Pena', 'Veterinaria', '3110001510', 'andres.pena@adopcion.com', '2025-11-11'),
(11, 'Camilo Ortiz', 'Auxiliar', '3110001661', 'camilo.ortiz@adopcion.com', '2025-12-12'),
(12, 'Paola Sanchez', 'Recepcionista', '3110001812', 'paola.sanchez@adopcion.com', '2025-01-13'),
(13, 'Ivan Duque', 'Veterinario', '3110001963', 'ivan.duque@adopcion.com', '2025-02-14'),
(14, 'Marcela Rey', 'Cuidadora', '3110002114', 'marcela.rey@adopcion.com', '2025-03-15'),
(15, 'Hugo Silva', 'Veterinaria', '3110002265', 'hugo.silva@adopcion.com', '2025-04-16'),
(16, 'Tatiana Leon', 'Auxiliar', '3110002416', 'tatiana.leon@adopcion.com', '2025-05-17'),
(17, 'Cristian Paz', 'Recepcionista', '3110002567', 'cristian.paz@adopcion.com', '2025-06-18'),
(18, 'Monica Vega', 'Veterinario', '3110002718', 'monica.vega@adopcion.com', '2025-07-19'),
(19, 'Sergio Nino', 'Cuidadora', '3110002869', 'sergio.nino@adopcion.com', '2025-08-20'),
(20, 'Angela Rivas', 'Veterinaria', '3110003020', 'angela.rivas@adopcion.com', '2025-09-21');

-- ============================================
-- TABLA: VACUNAS (20 filas)
-- ============================================

CREATE TABLE vacunas (
    id INTEGER PRIMARY KEY,
    mascota_id INTEGER NOT NULL,
    nombre_vacuna TEXT NOT NULL,
    codigo_vacuna TEXT UNIQUE,
    observaciones TEXT,
    costo REAL NOT NULL CHECK(costo > 0),
    activa INTEGER NOT NULL DEFAULT 1,
    fecha_aplicacion DATE NOT NULL,
    proxima_dosis DATE,

    FOREIGN KEY (mascota_id) REFERENCES mascotas(id) ON DELETE RESTRICT
);

INSERT INTO vacunas
(id, mascota_id, nombre_vacuna, codigo_vacuna, observaciones, costo, activa, fecha_aplicacion, proxima_dosis)
VALUES
(1, 41, 'Moquillo', 'VAC001', 'Aplicada correctamente', 100000, 1, '2026-01-02', NULL),
(2, 56, 'Moquillo', 'VAC002', 'Aplicada correctamente', 99000, 1, '2026-01-03', NULL),
(3, 78, 'Bordetella', 'VAC003', 'Sin novedades', 115000, 1, '2026-01-04', '2027-01-04'),
(4, 66, 'Parvovirus', 'VAC004', NULL, 119000, 1, '2026-01-05', '2027-01-05'),
(5, 15, 'Rabia', 'VAC005', 'Sin novedades', 98000, 1, '2026-01-06', '2027-01-06'),
(6, 50, 'Leptospirosis', 'VAC006', 'Sin novedades', 109000, 1, '2026-01-07', '2027-01-07'),
(7, 74, 'Leptospirosis', 'VAC007', 'Requiere seguimiento', 130000, 1, '2026-01-08', '2027-01-08'),
(8, 25, 'Triple Felina', 'VAC008', NULL, 98000, 1, '2026-01-09', '2027-01-09'),
(9, 33, 'Moquillo', 'VAC009', NULL, 128000, 1, '2026-01-10', NULL),
(10, 6, 'Triple Felina', 'VAC010', NULL, 81000, 0, '2026-01-11', '2027-01-11'),
(11, 79, 'Leptospirosis', 'VAC011', NULL, 109000, 1, '2026-01-12', '2027-01-12'),
(12, 1, 'Triple Felina', 'VAC012', 'Requiere seguimiento', 111000, 1, '2026-01-13', NULL),
(13, 67, 'Bordetella', 'VAC013', NULL, 128000, 1, '2026-01-14', '2027-01-14'),
(14, 26, 'Parvovirus', 'VAC014', NULL, 91000, 1, '2026-01-15', '2027-01-15'),
(15, 47, 'Parvovirus', 'VAC015', NULL, 115000, 1, '2026-01-16', '2027-01-16'),
(16, 70, 'Parvovirus', 'VAC016', NULL, 109000, 1, '2026-01-17', '2027-01-17'),
(17, 9, 'Leptospirosis', 'VAC017', 'Sin novedades', 128000, 1, '2026-01-18', '2027-01-18'),
(18, 61, 'Bordetella', 'VAC018', 'Aplicada correctamente', 107000, 1, '2026-01-19', '2027-01-19'),
(19, 43, 'Triple Felina', 'VAC019', 'Requiere seguimiento', 108000, 1, '2026-01-20', NULL),
(20, 59, 'Bordetella', 'VAC020', 'Sin novedades', 129000, 1, '2026-01-21', '2027-01-21');

-- ============================================
-- TABLA: ADOPCIONES (20 filas)
-- ============================================

CREATE TABLE adopciones (
    id INTEGER PRIMARY KEY,
    mascota_id INTEGER NOT NULL,
    adoptante_id INTEGER NOT NULL,
    fecha_adopcion DATE NOT NULL,
    estado TEXT NOT NULL DEFAULT 'Pendiente',

    FOREIGN KEY (mascota_id) REFERENCES mascotas(id) ON DELETE RESTRICT,
    FOREIGN KEY (adoptante_id) REFERENCES adoptantes(id) ON DELETE RESTRICT
);

INSERT INTO adopciones
(id, mascota_id, adoptante_id, fecha_adopcion, estado)
VALUES
(1, 31, 2, '2026-02-02', 'Finalizada'),
(2, 36, 3, '2026-02-03', 'Pendiente'),
(3, 57, 4, '2026-02-04', 'Pendiente'),
(4, 10, 5, '2026-02-05', 'Finalizada'),
(5, 37, 6, '2026-02-06', 'Finalizada'),
(6, 80, 7, '2026-02-07', 'Pendiente'),
(7, 35, 8, '2026-02-08', 'Pendiente'),
(8, 43, 9, '2026-02-09', 'Finalizada'),
(9, 41, 10, '2026-02-10', 'Pendiente'),
(10, 70, 11, '2026-02-11', 'Pendiente'),
(11, 11, 12, '2026-02-12', 'Finalizada'),
(12, 18, 13, '2026-02-13', 'Finalizada'),
(13, 20, 14, '2026-02-14', 'Finalizada'),
(14, 30, 15, '2026-02-15', 'Pendiente'),
(15, 50, 16, '2026-02-16', 'Pendiente'),
(16, 68, 17, '2026-02-17', 'Finalizada'),
(17, 28, 18, '2026-02-18', 'Pendiente'),
(18, 5, 19, '2026-02-19', 'Finalizada'),
(19, 27, 20, '2026-02-20', 'Finalizada'),
(20, 62, 1, '2026-02-21', 'Pendiente');
