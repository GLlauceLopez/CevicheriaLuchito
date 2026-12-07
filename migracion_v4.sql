USE luchito_el_picante;
CREATE TABLE IF NOT EXISTS cuenta_cliente (id_cuenta INT AUTO_INCREMENT PRIMARY KEY, correo VARCHAR(150) NOT NULL UNIQUE, clave_hash VARCHAR(255) NOT NULL, nombre VARCHAR(100) NOT NULL, telefono VARCHAR(20) NOT NULL, direccion VARCHAR(255) NOT NULL) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS cuenta_pedido (id_pedido INT PRIMARY KEY, id_cuenta INT NOT NULL, FOREIGN KEY(id_pedido) REFERENCES pedido(id_pedido), FOREIGN KEY(id_cuenta) REFERENCES cuenta_cliente(id_cuenta)) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS opinion (id_pedido INT PRIMARY KEY, estrellas INT NOT NULL CHECK(estrellas BETWEEN 1 AND 5), comentario VARCHAR(500) NOT NULL, FOREIGN KEY(id_pedido) REFERENCES cuenta_pedido(id_pedido)) ENGINE=InnoDB;
