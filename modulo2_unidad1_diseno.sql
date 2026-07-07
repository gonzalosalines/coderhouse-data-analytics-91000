--CREAR BASE DE DATOS

CREATE DATABASE modulo2_unidad1_diseno;
USE modulo2_unidad1_diseno;

--CREAR Tablas

CREATE TABLE Clientes(
IDCliente int NOT NULL IDENTITY(1,1) PRIMARY KEY,
Nombre_Cliente varchar(100) NOT NULL,
Perfil_Bio varchar(500) NOT NULL,
Fecha_Registro datetime NOT NULL,
)

--SELECT * FROM Clientes

CREATE TABLE Productos(
IDProductos int NOT NULL IDENTITY(1,1) PRIMARY KEY,
Descripcion varchar(255) NOT NULL,
Precio decimal(10,2) NOT NULL,
Esta_Activo BIT NOT NULL DEFAULT 1, -- Un tipo de dato Booleano para este proposito es mas eficiente
)
--SELECT * FROM Productos