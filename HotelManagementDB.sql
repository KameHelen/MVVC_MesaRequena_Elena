USE master;
GO

DROP DATABASE IF EXISTS HotelManagementDB;
GO


-- Crear la base de datos
CREATE DATABASE HotelManagementDB;
GO

USE HotelManagementDB;
GO

-- Crear tabla Categorias
CREATE TABLE Categorias (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL
);
GO

-- Crear tabla Usuarios
CREATE TABLE Usuarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Email NVARCHAR(255) NOT NULL
);
GO

-- Crear tabla Productos
CREATE TABLE Productos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Descripcion NVARCHAR(500),
    Precio DECIMAL(10,2) NOT NULL,
    CategoriaId INT NOT NULL,
    FOREIGN KEY (CategoriaId) REFERENCES Categorias(Id)
);
GO

-- Crear tabla Compras
CREATE TABLE Compras (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Fecha DATETIME2 NOT NULL DEFAULT GETDATE(),
    Total DECIMAL(10,2) NOT NULL,
    UsuarioNombre NVARCHAR(100) NOT NULL
);
GO

-- Crear tabla CompraDetalles
CREATE TABLE CompraDetalles (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    CompraId INT NOT NULL,
    ProductoId INT NOT NULL,
    Cantidad INT NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CompraId) REFERENCES Compras(Id),
    FOREIGN KEY (ProductoId) REFERENCES Productos(Id)
);
GO

-- Insertar categorías
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Habitacion Soledad (individual)', 'Habitación individual', 100, 1);
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Habitacion para Parejas (doble cama matrimonio)', 'Habitación doble con cama matrimonio', 200, 1);
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Habitacion solo Amigos (doble con camas individuales)', 'Habitación doble con camas individuales', 300, 1);
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Habitacion Tres no son multitud (habitacion doble cama matrimonio con cama supletoria o cuna)', 'Habitación doble con cama supletoria o cuna', 400, 1);
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Suit nupcial', 'Suite nupcial', 500, 2);
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Suit negocios', 'Suite de negocios', 600, 2);

-- Insertar productos
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Habitación Doble', 'Habitación con dos camas', 80.00, 1);
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Suite Presidencial', 'Suite de lujo', 250.00, 2);
INSERT INTO Productos (Nombre, Descripcion, Precio, CategoriaId) VALUES ('Desayuno', 'Desayuno buffet', 15.00, 3);

-- Insertar usuarios
INSERT INTO Usuarios (Nombre, Email) VALUES ('Elena Mesa', 'elena@hotel.com');
INSERT INTO Usuarios (Nombre, Email) VALUES ('Admin', 'admin@hotel.com');
