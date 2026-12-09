CREATE DATABASE firma_abogados;

USE firma_abogados;


CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    usuario VARCHAR(50) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL
);

CREATE TABLE aseguradoras (
    id_aseguradora INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE tipos_casos (
    id_tipo_caso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE abogados (
    id_abogado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE juzgados (
    id_juzgado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE expedientes (
    id_expediente INT AUTO_INCREMENT PRIMARY KEY,
    conductor VARCHAR(100) NOT NULL,
    numero_caso VARCHAR(30) NOT NULL,
    id_aseguradora INT NOT NULL,
    id_tipo_caso INT NOT NULL,
    id_abogado INT NOT NULL,
    id_juzgado INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_finalizacion DATE,
    formato VARCHAR(50),
    estado ENUM('Pendiente', 'En curso', 'Cerrado') DEFAULT 'Pendiente',
    FOREIGN KEY (id_aseguradora) REFERENCES aseguradoras(id_aseguradora),
    FOREIGN KEY (id_tipo_caso) REFERENCES tipos_casos(id_tipo_caso),
    FOREIGN KEY (id_abogado) REFERENCES abogados(id_abogado),
    FOREIGN KEY (id_juzgado) REFERENCES juzgados(id_juzgado)
);


INSERT INTO aseguradoras (nombre) VALUES
('ASSA'),
('ANCON'),
('CONANCE'),
('INTEROCEANICA'),
('PARTICULAR');

INSERT INTO tipos_casos (nombre) VALUES
('Transito'),
('Penal');

INSERT INTO abogados (nombre) VALUES
('Diane Campbell'),
('Harold Gray'),
('William Harris'),
('Keith Lee'),
('Samuel Jackson');

INSERT INTO juzgados (nombre) VALUES
('Juzgado 1ro (Pedregal)'),
('Juzgado 2do (Pedregal)'),
('Juzgado 3ro (Pedregal)'),
('Juzgado 4to (Pedregal)'),
('Juzgado 5to (Pedregal)');

INSERT INTO expedientes
(conductor, numero_caso, id_aseguradora, id_tipo_caso,
id_abogado, id_juzgado, fecha_inicio,
fecha_finalizacion, formato, estado)
VALUES
('Franco Campbell', '5435435', 1, 2, 2, 2,
'2019-01-09', '2019-03-15', '5435435', 'Cerrado'),

('Anthony Trejo', '1002', 1, 1, 1, 5,
'2019-01-07', NULL, '1002', 'Pendiente'),

('Angel Delgado', '1003', 2, 2, 2, 4,
'2019-01-07', NULL, '1003', 'En curso'),

('Ricardo de Alba', '1004', 1, 1, 3, 3,
'2019-01-07', NULL, '1004', 'Pendiente'),

('Martin Amado Martinez', '1005', 1, 2, 4, 1,
'2017-03-09', NULL, '1005', 'En curso');


CREATE VIEW vista_expedientes AS
SELECT
    expedientes.id_expediente,
    expedientes.conductor,
    expedientes.numero_caso,
    aseguradoras.nombre AS aseguradora,
    tipos_casos.nombre AS tipo_caso,
    abogados.nombre AS abogado,
    juzgados.nombre AS juzgado,
    expedientes.fecha_inicio,
    expedientes.fecha_finalizacion,
    expedientes.estado
FROM expedientes
JOIN aseguradoras ON expedientes.id_aseguradora = aseguradoras.id_aseguradora
JOIN tipos_casos ON expedientes.id_tipo_caso = tipos_casos.id_tipo_caso
JOIN abogados ON expedientes.id_abogado = abogados.id_abogado
JOIN juzgados ON expedientes.id_juzgado = juzgados.id_juzgado;


CREATE VIEW vista_pendientes AS
SELECT id_expediente, conductor, numero_caso, fecha_inicio, estado
FROM expedientes
WHERE estado = 'Pendiente';


CREATE VIEW vista_cerrados AS
SELECT id_expediente, conductor, numero_caso, fecha_finalizacion, estado
FROM expedientes
WHERE estado = 'Cerrado';
