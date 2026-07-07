-- CREAR BASE DE DATOS
CREATE DATABASE modulo2_unidad1_diseno;
GO
USE modulo2_unidad1_diseno;
GO

-- CREAR TABLA: clientes
CREATE TABLE clientes (
    id_cliente INT NOT NULL IDENTITY(1,1) PRIMARY KEY, -- INT + IDENTITY genera un ID único autoincremental, ideal para clave primaria
    nombre VARCHAR(100) NOT NULL,                      -- Texto acotado a 100 caracteres, suficiente para nombre y apellido
    perfil_bio VARCHAR(500) NOT NULL,                  -- Texto largo para bio/notas; VARCHAR evita usar TEXT, que está obsoleto en SQL Server
    fecha_registro DATE NOT NULL                        -- Solo necesitamos el día de alta, no la hora exacta -> DATE en vez de DATETIME
);

-- CREAR TABLA: productos
CREATE TABLE productos (
    id_producto INT NOT NULL IDENTITY(1,1) PRIMARY KEY, -- INT + IDENTITY para autoincremento del ID
    descripcion VARCHAR(255) NOT NULL,                  -- Texto acotado a 255 caracteres, suficiente para describir un producto
    precio DECIMAL(10,2) NOT NULL,                      -- DECIMAL es exacto para dinero (a diferencia de FLOAT, que puede redondear mal); 10 dígitos totales, 2 decimales
    esta_activo BIT NOT NULL DEFAULT 1                  -- BIT almacena 0/1, más eficiente que texto para un flag booleano; por defecto activo
);