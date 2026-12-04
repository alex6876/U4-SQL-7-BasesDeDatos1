CREATE DATABASE IF NOT EXISTS hoteleriayreservas_3fn;
USE hoteleriayreservas_3fn;

CREATE TABLE Hoteles (
    Codigo VARCHAR(30) PRIMARY KEY,
    Nombre VARCHAR(120) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    datos_de_contacto VARCHAR(120)
);

CREATE TABLE Habitaciones (
    Numero_Habitacion INT PRIMARY KEY,
    Codigo VARCHAR(30) NOT NULL,
    Tipo_Habitacion VARCHAR(60) NOT NULL,
    Piso INT NOT NULL,
    tarifa DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_habitacion_hotel
        FOREIGN KEY (Codigo) REFERENCES Hoteles(Codigo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Huespedes (
    Tipo_Documento VARCHAR(30) NOT NULL,
    numero_Documento VARCHAR(40) NOT NULL,
    Nombre VARCHAR(80) NOT NULL,
    Apellido VARCHAR(80) NOT NULL,
    direccion VARCHAR(150),
    Telefono VARCHAR(40),
    email VARCHAR(120),
    PRIMARY KEY (Tipo_Documento, numero_Documento)
);

CREATE TABLE Reservas (
    id_Reserva VARCHAR(30) PRIMARY KEY,
    Codigo VARCHAR(30) NOT NULL,
    Tipo_Documento VARCHAR(30) NOT NULL,
    numero_Documento VARCHAR(40) NOT NULL,
    Fecha_inicio DATE NOT NULL,
    Fecha_Final DATE NOT NULL,
    Estado VARCHAR(40) NOT NULL,
    Habitacion_especifica INT NOT NULL,
    CONSTRAINT fk_reserva_hotel
        FOREIGN KEY (Codigo) REFERENCES Hoteles(Codigo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_reserva_huesped
        FOREIGN KEY (Tipo_Documento, numero_Documento) REFERENCES Huespedes(Tipo_Documento, numero_Documento)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_reserva_habitacion
        FOREIGN KEY (Habitacion_especifica) REFERENCES Habitaciones(Numero_Habitacion)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Detalle_Reservas (
    id_detalle VARCHAR(30) PRIMARY KEY,
    id_Reserva VARCHAR(30) NOT NULL,
    Codigo VARCHAR(30) NOT NULL,
    Numero_Habitacion INT NOT NULL,
    Fecha_Final DATE NOT NULL,
    Cantidad_huespedes INT NOT NULL,
    CONSTRAINT fk_detalle_reserva
        FOREIGN KEY (id_Reserva) REFERENCES Reservas(id_Reserva)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detalle_hotel
        FOREIGN KEY (Codigo) REFERENCES Hoteles(Codigo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_detalle_habitacion
        FOREIGN KEY (Numero_Habitacion) REFERENCES Habitaciones(Numero_Habitacion)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Estancias (
    id_Estancia VARCHAR(30) PRIMARY KEY,
    id_detalle VARCHAR(30) NOT NULL,
    EstadoHuesped VARCHAR(50) NOT NULL,
    observaciones VARCHAR(180),
    Cantidad_de_huespedes INT NOT NULL,
    CONSTRAINT fk_estancia_detalle
        FOREIGN KEY (id_detalle) REFERENCES Detalle_Reservas(id_detalle)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Servicios_Adicionales (
    id_servicio VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(180),
    categoria VARCHAR(60),
    precio_base DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Consumo (
    id_Consumo VARCHAR(30) PRIMARY KEY,
    id_Estancia VARCHAR(30) NOT NULL,
    id_servicio VARCHAR(30) NOT NULL,
    Fecha_consumo DATE NOT NULL,
    Cantidad INT NOT NULL,
    Costo DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_consumo_estancia
        FOREIGN KEY (id_Estancia) REFERENCES Estancias(id_Estancia)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_consumo_servicio
        FOREIGN KEY (id_servicio) REFERENCES Servicios_Adicionales(id_servicio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Hoteles (Codigo, Nombre, direccion, ciudad, datos_de_contacto) VALUES
    ('HT-01', 'Gran Hotel Mendoza', 'Av. San Martin 1200', 'Mendoza', '261-4201000'),
    ('HT-02', 'Posada del Valle', 'Ruta 143 Km 5', 'San Rafael', '260-4422000');

INSERT INTO Habitaciones (Numero_Habitacion, Codigo, Tipo_Habitacion, Piso, tarifa) VALUES
    (101, 'HT-01', 'Doble', 1, 35000.00),
    (12, 'HT-02', 'Simple', 1, 60000.00);

INSERT INTO Huespedes (Tipo_Documento, numero_Documento, Nombre, Apellido, direccion, Telefono, email) VALUES
    ('DNI', '34555666', 'Valentina', 'Gomez', 'Belgrano 340', '261-555111', 'valen@mail.com'),
    ('Pasaporte', 'AA008877', 'Lucas', 'Silva', 'Mitre 80', '260-999222', 'lucas@mail.com');

INSERT INTO Reservas (id_Reserva, Codigo, Tipo_Documento, numero_Documento, Fecha_inicio, Fecha_Final, Estado, Habitacion_especifica) VALUES
    ('RES-10', 'HT-01', 'DNI', '34555666', '2026-12-10', '2026-12-15', 'Confirmada', 101),
    ('RES-11', 'HT-02', 'Pasaporte', 'AA008877', '2026-12-20', '2026-12-23', 'Pendiente', 12);

INSERT INTO Detalle_Reservas (id_detalle, id_Reserva, Codigo, Numero_Habitacion, Fecha_Final, Cantidad_huespedes) VALUES
    ('DET-01', 'RES-10', 'HT-01', 101, '2026-12-15', 2),
    ('DET-03', 'RES-11', 'HT-02', 12, '2026-12-23', 1);

INSERT INTO Estancias (id_Estancia, id_detalle, EstadoHuesped, observaciones, Cantidad_de_huespedes) VALUES
    ('EST-01', 'DET-01', 'Alojado', 'Check-in temprano', 2),
    ('EST-02', 'DET-03', 'Reservado', 'Ninguna', 1);

INSERT INTO Servicios_Adicionales (id_servicio, nombre, descripcion, categoria, precio_base) VALUES
    ('SRV-01', 'Spa', 'Circuito hidrico', 'Bienestar', 25000.00),
    ('SRV-03', 'Excursion Bodegas Tour dia', 'Tour dia completo', 'Turismo', 40000.00);

INSERT INTO Consumo (id_Consumo, id_Estancia, id_servicio, Fecha_consumo, Cantidad, Costo) VALUES
    ('CON-50', 'EST-01', 'SRV-01', '2026-12-11', 2, 50000.00),
    ('CON-60', 'EST-02', 'SRV-03', '2026-12-21', 1, 40000.00);

SELECT * FROM Hoteles;

SELECT
    id_Reserva AS reserva,
    Fecha_inicio AS ingreso,
    Fecha_Final AS egreso,
    Estado
FROM Reservas;

SELECT DISTINCT Tipo_Habitacion
FROM Habitaciones;

SELECT Numero_Habitacion, Codigo, Tipo_Habitacion, tarifa
FROM Habitaciones
WHERE tarifa >= 35000.00 AND Piso = 1;

SELECT Tipo_Documento, numero_Documento, Nombre, Apellido, email
FROM Huespedes
WHERE email LIKE '%@mail.com';

SELECT id_Estancia, EstadoHuesped, observaciones
FROM Estancias
WHERE observaciones IS NOT NULL;

SELECT Numero_Habitacion, Tipo_Habitacion, tarifa
FROM Habitaciones
ORDER BY tarifa DESC, Numero_Habitacion ASC;

SELECT id_Consumo, Fecha_consumo, Cantidad, Costo
FROM Consumo
ORDER BY Costo DESC;

UPDATE Reservas
SET Estado = 'Confirmada'
WHERE id_Reserva = 'RES-11';

UPDATE Habitaciones
SET tarifa = tarifa + 5000.00
WHERE Numero_Habitacion = 101;

DELETE FROM Consumo
WHERE id_Consumo = 'CON-60';