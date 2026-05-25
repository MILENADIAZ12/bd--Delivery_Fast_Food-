CREATE DATABASE Delivery_Fast_Food;
USE Delivery_Fast_Food;



CREATE TABLE usuario(
    id_usuario INT AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    correo VARCHAR(30) NOT NULL UNIQUE,
    contraseña VARCHAR(12) NOT NULL,
    telefono VARCHAR(10) NOT NULL,
    rol VARCHAR(50) NOT NULL,

    PRIMARY KEY(id_usuario)
);



CREATE TABLE administrador(
    id_admin INT AUTO_INCREMENT,
    id_usuario INT NOT NULL,

    PRIMARY KEY(id_admin),

    FOREIGN KEY(id_usuario)
        REFERENCES usuario(id_usuario)
);



CREATE TABLE repartidor(
    id_repartidor INT AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    vehiculo VARCHAR(50),
    estado_disponibilidad VARCHAR(30),

    PRIMARY KEY(id_repartidor),

    FOREIGN KEY(id_usuario)
        REFERENCES usuario(id_usuario)
);



CREATE TABLE cliente(
    id_cliente INT AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    direccion_principal VARCHAR(50) NOT NULL,

    PRIMARY KEY(id_cliente),

    FOREIGN KEY(id_usuario)
        REFERENCES usuario(id_usuario)
);



CREATE TABLE pedido(
    id_pedido INT AUTO_INCREMENT,
    fecha_pedido DATE NOT NULL,
    estado_pedido VARCHAR(20) NOT NULL,
    id_cliente INT NOT NULL,
    id_repartidor INT NOT NULL,

    PRIMARY KEY(id_pedido),

    FOREIGN KEY(id_cliente)
        REFERENCES cliente(id_cliente),

    FOREIGN KEY(id_repartidor)
        REFERENCES repartidor(id_repartidor)
);



CREATE TABLE producto(
    id_producto INT AUTO_INCREMENT,
    nombre_producto VARCHAR(50) NOT NULL,
    descripcion VARCHAR(150) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    categoria VARCHAR(50) NOT NULL,

    PRIMARY KEY(id_producto)
);



CREATE TABLE detalle_pedido(
    id_detalle INT AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,

    PRIMARY KEY(id_detalle),

    FOREIGN KEY(id_pedido)
        REFERENCES pedido(id_pedido),

    FOREIGN KEY(id_producto)
        REFERENCES producto(id_producto)
);


CREATE TABLE pago(
    id_pago INT AUTO_INCREMENT,
    metodo_pago VARCHAR(20) NOT NULL,
    fecha_pago DATE NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    estado_pago VARCHAR(30) NOT NULL,
    id_pedido INT NOT NULL,

    PRIMARY KEY(id_pago),

    FOREIGN KEY(id_pedido)
        REFERENCES pedido(id_pedido)
);


CREATE TABLE direccion(
    id_direccion INT AUTO_INCREMENT,
    ciudad VARCHAR(30) NOT NULL,
    barrio VARCHAR(30) NOT NULL,
    calle VARCHAR(50) NOT NULL,
    referencia VARCHAR(50) NOT NULL,
    id_cliente INT NOT NULL,

    PRIMARY KEY(id_direccion),

    FOREIGN KEY(id_cliente)
        REFERENCES cliente(id_cliente)
);