CREATE DATABASE retail_project;

DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS ventas; 

CREATE TABLE clientes(
	id_clientes INT IDENTITY(1,1),
	nombre VARCHAR(100) NOT NULL,
	email VARCHAR(100) NOT NULL,
	edad INT NOT NULL,
	fecha_registro DATE DEFAULT CAST(GETDATE() AS DATE),
	
	CONSTRAINT PK_cliente PRIMARY KEY (id_clientes),
	CONSTRAINT UN_email UNIQUE (email),
	CONSTRAINT CHE_edad CHECK(edad >= 18)
)
	
CREATE TABLE productos(
	id_producto INT IDENTITY(1,1),
	codigo_producto VARCHAR(100) NOT NULL,
	nombre_producto VARCHAR(100),
	email VARCHAR(100),
	categoria VARCHAR(50) NOT NULL,
	stock INT NOT NULL DEFAULT 0,
	precio DECIMAL(10,2) NOT NULL DEFAULT 0,
	
	-- Restricciones de la tabla CONSTRAINS
	CONSTRAINT PK_productos PRIMARY KEY (id_producto),
	CONSTRAINT CH_precio CHECK(precio > 0),
	CONSTRAINT CH_stock CHECK(stock >= 0)
)
	
CREATE TABLE ventas(
	id_ventas INT IDENTITY(1,1),
	id_cliente INT NOT NULL,
	id_producto INT NOT NULL,
	cantidad INT NOT NULL,
	fecha_venta DATE DEFAULT CAST(GETDATE() AS DATE),
	
	CONSTRAINT PK_ventas PRIMARY KEY (id_ventas),
	CONSTRAINT FK_clientes FOREIGN KEY (id_cliente) REFERENCES clientes (id_clientes),
	CONSTRAINT FK_productos FOREIGN KEY (id_producto) REFERENCES productos (id_producto),
	CONSTRAINT cant CHECK (cantidad >0)

)

-- INSERTAR INFORMACION DENTRO DE LAS TABLAS

BEGIN TRANSACTION;

    -- Inserción de 5 registros en 'clientes'
    INSERT INTO clientes (nombre, email, edad) VALUES
    ('Juan Pérez', 'juan.perez@email.com', 30),
    ('María Rodríguez', 'maria.rod@email.com', 25),
    ('Carlos Tévez', 'carlitos@email.com', 42),
    ('Ana Silva', 'ana.silva@email.com', 19),
    ('Lucía Méndez', 'lucia.m@email.com', 35);

    -- Inserción de 5 registros en 'productos'
    INSERT INTO productos (codigo_producto,nombre_producto, categoria, precio, stock) VALUES
    ('ART1','Mouse Logi M180', 'Periféricos', 25.50, 50),
    ('ART2','Teclado Mecánico', 'Periféricos', 85.00, 20),
    ('ART3','Monitor 24" IPS', 'Monitores', 199.99, 15),
    ('ART4','Monitor 27" 144Hz', 'Monitores', 299.50, 8),
    ('ART5','Auriculares Gamer', 'Audio', 45.00, 30);

    -- Inserción de 5 registros en 'ventas' (utilizando IDs válidos)
    INSERT INTO ventas (id_cliente, id_producto, cantidad) VALUES
    (1, 1, 2), -- Juan compra 2 mice
    (2, 3, 1), -- María compra 1 monitor de 24"
    (3, 2, 1), -- Carlos compra 1 teclado
    (4, 5, 3), -- Ana compra 3 auriculares
    (5, 4, 1); -- Lucía compra 1 monitor de 27"

COMMIT TRANSACTION;

-- 1. UPDATE masivo de precios con WHERE basado en una categoría específica
-- Incrementa un 10% el precio de la categoría 'Periféricos'

UPDATE productos
SET precio = precio * 1.10
WHERE categoria = 'Periféricos';

-- 2. DELETE de un registro de prueba específico con WHERE
-- Elimina la venta de Ana (ID 4) utilizando el identificador único
DELETE FROM ventas
WHERE venta_id = 4;