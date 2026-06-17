-- Crear la base de datos de ejemplo
CREATE DATABASE bd_ejemplo;
GO

USE bd_ejemplo;
GO

-- Crear una tabla de prueba
CREATE TABLE productos (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    fecha_creacion DATETIME DEFAULT GETDATE()
);
GO

-- Insertar datos de ejemplo
INSERT INTO productos (nombre, precio) VALUES 
('Laptop Pro 15', 1299.99),
('Mouse Ergonómico Inalámbrico', 49.50),
('Monitor 4K 27 pulgadas', 349.00);
GO