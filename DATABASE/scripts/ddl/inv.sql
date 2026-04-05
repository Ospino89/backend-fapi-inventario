
CREATE SCHEMA inv AUTHORIZATION inv_admin;


CREATE TABLE inv.categories (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    descripcion TEXT
);


CREATE TABLE inv.almacenes (
    id_almacen SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(255) NOT NULL
);



CREATE TABLE inv.metodos_pago(
    id_metodo SERIAL PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);


CREATE TABLE inv.clientes (
    id_cliente SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    numero_documento VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE inv.inventarios (
    id_inventario SERIAL PRIMARY KEY,
    id_producto INT NOT NULL,
    id_almacen INT NOT NULL,
    cantidad_disponible INT NOT NULL,
    cantidad_reservada INT DEFAULT 0,
    ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE inv.productos (
    id_producto SERIAL PRIMARY KEY,
    id_categoria INT NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);


CREATE TABLE inv.ventas (
    id_venta SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_almacen INT NOT NULL,
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10, 2) NOT NULL
);

CREATE TABLE inv.detalles_venta (
    id_detalle SERIAL PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL
);


CREATE TABLE inv.pagos (
    id_pago SERIAL PRIMARY KEY,
    id_venta INT NOT NULL,
    id_metodo INT NOT NULL,
    monto DECIMAL(10, 2) NOT NULL,
    referencia_pago VARCHAR(255),
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(20) NOT NULL
);


CREATE TABLE inv.movimientos(
    id_movimiento SERIAL PRIMARY KEY,
    id_producto INT NOT NULL,
    id_almacen INT,
    cantidad INT NOT NULL,
    fecha_movimiento TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    referencia VARCHAR(255),
    nota TEXT
);






ALTER TABLE inv.pagos 
ADD CONSTRAINT fk_pago_metodo
FOREIGN KEY (id_metodo)
REFERENCES inv.metodos_pago(id_metodo);

ALTER TABLE inv.pagos
ADD CONSTRAINT fk_pago_venta
FOREIGN KEY (id_venta)
REFERENCES inv.ventas(id_venta);

ALTER TABLE inv.movimientos
ADD CONSTRAINT fk_movimiento_almacen
FOREIGN KEY (id_almacen)
REFERENCES inv.almacenes(id_almacen);

ALTER TABLE inv.movimientos
ADD CONSTRAINT fk_movimiento_producto   
FOREIGN KEY (id_producto)
REFERENCES inv.productos(id_producto);

ALTER TABLE inv.detalles_venta
ADD CONSTRAINT fk_detalle_venta_producto
FOREIGN KEY (id_producto)
REFERENCES inv.productos(id_producto);

ALTER TABLE inv.detalles_venta
ADD CONSTRAINT fk_detalle_venta_venta
FOREIGN KEY (id_venta)
REFERENCES inv.ventas(id_venta);

ALTER TABLE inv.inventarios
ADD CONSTRAINT fk_inventario_producto
FOREIGN KEY (id_producto)
REFERENCES inv.productos(id_producto);

ALTER TABLE inv.inventarios
ADD CONSTRAINT fk_inventario_almacen
FOREIGN KEY (id_almacen)
REFERENCES inv.almacenes(id_almacen);

ALTER TABLE inv.productos
ADD CONSTRAINT fk_producto_categoria
FOREIGN KEY (id_categoria)
REFERENCES inv.categories(id_categoria);

ALTER TABLE inv.ventas
ADD CONSTRAINT fk_venta_cliente
FOREIGN KEY (id_cliente)
REFERENCES inv.clientes(id_cliente);

ALTER TABLE inv.ventas
ADD CONSTRAINT fk_venta_almacen
FOREIGN KEY (id_almacen)
REFERENCES inv.almacenes(id_almacen);


