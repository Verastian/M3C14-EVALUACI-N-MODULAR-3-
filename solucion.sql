-- 1. CREACIÓN DE LA BASE DE DATOS
-- CREATE DATABASE clinica_veterinaria;

-- Tabla Dueño
CREATE TABLE duenos (
    id_dueno SERIAL PRIMARY KEY, 
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200),
    telefono VARCHAR(20)
);

-- Tabla Mascota
CREATE TABLE mascotas (
    id_mascota SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(50),
    fecha_nacimiento DATE,
    id_dueno INT REFERENCES duenos(id_dueno) ON DELETE CASCADE 
);

-- Tabla Profesional
CREATE TABLE profesionales (
    id_profesional SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100)
);

-- Tabla Atención
CREATE TABLE atenciones (
    id_atencion SERIAL PRIMARY KEY,
    fecha_atencion DATE DEFAULT CURRENT_DATE,
    descripcion TEXT,
    id_mascota INT REFERENCES mascotas(id_mascota) ON DELETE CASCADE,
    id_profesional INT REFERENCES profesionales(id_profesional)
);

-- 3. INSERCIÓN DE DATOS DE EJEMPLO

-- Insertar Dueños
INSERT INTO duenos (nombre, direccion, telefono) VALUES
('Juan Pérez', 'Calle Falsa 123', '555-1234'),
('Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
('Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

-- Insertar Mascotas
INSERT INTO mascotas (nombre, tipo, fecha_nacimiento, id_dueno) VALUES
('Rex', 'Perro', '2020-05-10', 1),
('Luna', 'Gato', '2019-02-20', 2),
('Fido', 'Perro', '2021-03-15', 3);

-- Insertar Profesionales
INSERT INTO profesionales (nombre, especialidad) VALUES
('Dr. Martinez', 'Veterinario General'),
('Dr. Pérez', 'Especialista en dermatología'),
('Dr. López', 'Cardiólogo veterinario');

-- Insertar Atenciones
INSERT INTO atenciones (fecha_atencion, descripcion, id_mascota, id_profesional) VALUES
('2025-03-01', 'Chequeo general', 1, 1),
('2025-03-05', 'Tratamiento dermatológico', 2, 2),
('2025-03-07', 'Consulta cardiológica', 3, 3);


-- 4. CONSULTAS REQUERIDAS POR LA GUÍA

-- 2. Obtener todos los dueños y sus mascotas 
SELECT d.nombre AS nombre_dueno, m.nombre AS nombre_mascota, m.tipo
FROM duenos d
JOIN mascotas m ON d.id_dueno = m.id_dueno;

-- 3. Obtener atenciones con detalles del profesional 
SELECT a.fecha_atencion, m.nombre AS mascota, p.nombre AS profesional, a.descripcion
FROM atenciones a
JOIN mascotas m ON a.id_mascota = m.id_mascota
JOIN profesionales p ON a.id_profesional = p.id_profesional;

-- 4. Contar la cantidad de atenciones por profesional 
SELECT p.nombre, COUNT(a.id_atencion) AS total_atenciones
FROM profesionales p
LEFT JOIN atenciones a ON p.id_profesional = a.id_profesional
GROUP BY p.nombre;

-- 5. Actualizar la dirección de un dueño
--SELECT * FROM duenos WHERE nombre = 'Juan Pérez';
UPDATE duenos 
SET direccion = 'Nueva Avenida Centenario 100' 
WHERE nombre = 'Juan Pérez';
--SELECT * FROM duenos WHERE nombre = 'Juan Pérez';

-- 6. Eliminar una atención específica
--SELECT * FROM atenciones WHERE id_atencion = 2;
DELETE FROM atenciones 
WHERE id_atencion = 2;
--SELECT * FROM atenciones WHERE id_atencion = 2;

-- 7. TRANSACCIÓN
SELECT * FROM mascotas;
BEGIN;

-- Agregar nueva mascota 
INSERT INTO mascotas (nombre, tipo, fecha_nacimiento, id_dueno) 
VALUES ('Max', 'Perro', '2024-01-01', 3);

-- atención para la nueva mascota 
INSERT INTO atenciones (fecha_atencion, descripcion, id_mascota, id_profesional) 
VALUES (CURRENT_DATE, 'Vacunación inicial', (SELECT id_mascota FROM mascotas WHERE nombre = 'Max' LIMIT 1), 1);

-- Actualizar teléfono 
UPDATE duenos 
SET telefono = '555-0000' 
WHERE id_dueno = 3;

COMMIT; -- Confirmar
-- ROLLBACK; -- Por si falla
-- DELETE FROM mascotas WHERE id_mascota = 4;
SELECT * FROM mascotas;