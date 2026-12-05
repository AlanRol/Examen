-- Crear la base de datos.
CREATE DATABASE IF NOT EXISTS tienda;

-- Seleccionar la base de datos.
USE tienda;

-- Tabla para guardar las cuentas de los usuarios.
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- Tabla para guardar los productos del catálogo.
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    precio DECIMAL(10,2) NOT NULL
);

-- Productos de ejemplo para mostrar en el catálogo.
INSERT INTO productos (nombre, descripcion, precio) VALUES
('Chocolate', 'Pastel de chocolate', 450.00),
('Redvelvet', 'Pastel de redvelvet', 450.00),
('Vainilla', 'Pastel de vainilla', 450.00);
