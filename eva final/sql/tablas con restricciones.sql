DROP DATABASE IF EXISTS FormularioWeb;

-- CREAR BASE DE DATOS
CREATE DATABASE IF NOT EXISTS FormularioWeb;
USE FormularioWeb;

-- TABLA: usuarios 
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    password VARCHAR(200) NOT NULL,
    puntos INT DEFAULT 0,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    social_id VARCHAR(100),
    provider VARCHAR(50),
    nombre VARCHAR(200) NOT NULL,
    rol ENUM('ADMIN','USER') DEFAULT 'USER',
    activo TINYINT DEFAULT 1,
    -- USUARIO RESTRICCIONES:
    CHECK (puntos >= 0),                           -- R1: Puntos no negativos
    CHECK (telefono IS NULL OR LENGTH(telefono) >= 9), -- R2: Teléfono mínimo 9 dígitos si existe
    CHECK (email LIKE '%@%.%'),                    -- R3: Email con formato válido
    CHECK (LENGTH(password) >= 5),                 -- R4: Password mínimo 5 caracteres
    CHECK (LENGTH(nombre) >= 2),                   -- R5: Nombre mínimo 2 caracteres
    CHECK (activo IN (0, 1))                       -- R6: Activo solo 0 o 1
);

-- TABLA: categorias 
CREATE TABLE IF NOT EXISTS categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    tipo_fertilizante VARCHAR(50) NOT NULL,
    estado TINYINT DEFAULT 1,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -- CATEGORIA RESTRICCIONES:
    CHECK (LENGTH(nombre) >= 3),                   -- R1: Nombre mínimo 3 caracteres
    CHECK (LENGTH(tipo_fertilizante) >= 2),        -- R2: Tipo fertilizante mínimo 2 caracteres
    CHECK (estado IN (0, 1))                       -- R3: Estado solo 0 o 1
);

-- TABLA: productos 
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    categoria VARCHAR(100),
    stock INT DEFAULT 0,
    imagen_url VARCHAR(500),
    activo TINYINT DEFAULT 1,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- PRODUCTO RESTRICCIONES:
    CHECK (precio > 0),                            -- R1: Precio mayor a cero
    CHECK (stock >= 0),                            -- R2: Stock no negativo
    CHECK (LENGTH(nombre) >= 3),                   -- R3: Nombre mínimo 3 caracteres
    CHECK (activo IN (0, 1))                       -- R4: Activo solo 0 o 1
);

-- TABLA: pedidos 
CREATE TABLE IF NOT EXISTS pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    nombre_cliente VARCHAR(100) NOT NULL,
    email_cliente VARCHAR(100) NOT NULL,
    telefono_cliente VARCHAR(20) NOT NULL,
    direccion_cliente TEXT NOT NULL,
    metodo_pago VARCHAR(50) NOT NULL,
    fecha_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL,
    estado VARCHAR(50) DEFAULT 'pendiente',
    datos_pedido TEXT,
    -- PEDIDO RESTRICCIONES:
    CHECK (total > 0),                             -- R1: Total mayor a cero
    CHECK (LENGTH(telefono_cliente) >= 9),         -- R2: Teléfono mínimo 9 dígitos
    CHECK (email_cliente LIKE '%@%.%'),            -- R3: Email con formato válido
    CHECK (LENGTH(nombre_cliente) >= 3),           -- R4: Nombre mínimo 3 caracteres
    CHECK (LENGTH(direccion_cliente) >= 5),        -- R5: Dirección mínima 5 caracteres
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL
);

-- TABLA: pedido_detalle 
CREATE TABLE IF NOT EXISTS pedido_detalle (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    -- PEDIDO_DETALLE RESTRICCIONES:
    CHECK (cantidad > 0),                          -- R1: Cantidad mayor a cero
    CHECK (precio_unitario > 0),                   -- R2: Precio unitario mayor a cero
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE
);

-- TABLA: direcciones 
CREATE TABLE IF NOT EXISTS direcciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    alias VARCHAR(50),
    calle VARCHAR(200) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    estado VARCHAR(100),
    codigo_postal VARCHAR(20),
    pais VARCHAR(100) NOT NULL,
    es_principal TINYINT DEFAULT 0,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- DIRECCION RESTRICCIONES:
    CHECK (LENGTH(calle) >= 3),                    -- R1: Calle mínima 3 caracteres
    CHECK (LENGTH(ciudad) >= 3),                   -- R2: Ciudad mínima 3 caracteres
    CHECK (LENGTH(pais) >= 2),                     -- R3: País mínimo 2 caracteres
    CHECK (es_principal IN (0, 1)),                -- R4: Es_principal solo 0 o 1
    CHECK (alias IS NULL OR LENGTH(alias) >= 2),   -- R5: Alias mínimo 2 caracteres si existe
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- TABLA: resenas 
CREATE TABLE IF NOT EXISTS resenas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    producto_id INT NOT NULL,
    calificacion INT NOT NULL,
    comentario TEXT,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- RESEÑA RESTRICCIONES:
    CHECK (calificacion BETWEEN 1 AND 5),          -- R1: Calificación entre 1-5
    CHECK (comentario IS NULL OR LENGTH(comentario) >= 5), -- R2: Comentario mínimo 5 caracteres si existe
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE
);

-- TABLA: lista_deseos 
CREATE TABLE IF NOT EXISTS lista_deseos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    producto_id INT NOT NULL,
    fecha_agregado DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- LISTA_DESEOS RESTRICCIONES:
    UNIQUE KEY unique_usuario_producto (usuario_id, producto_id), -- R1: Un producto por usuario en lista deseos
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE
);

-- TABLA: preferencias_notificacion 
CREATE TABLE IF NOT EXISTS preferencias_notificacion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    email_notificaciones TINYINT DEFAULT 1,
    sms_notificaciones TINYINT DEFAULT 0,
    emails_promocionales TINYINT DEFAULT 1,
    fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    -- PREFERENCIAS_NOTIFICACION RESTRICCIONES:
    CHECK (email_notificaciones IN (0, 1)),        -- R1: Email_notificaciones solo 0 o 1
    CHECK (sms_notificaciones IN (0, 1)),          -- R2: Sms_notificaciones solo 0 o 1
    CHECK (emails_promocionales IN (0, 1)),        -- R3: Emails_promocionales solo 0 o 1
    UNIQUE KEY unique_usuario (usuario_id),        -- R4: Una configuración por usuario
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- TABLA: contactos
CREATE TABLE IF NOT EXISTS contactos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    mensaje TEXT NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    ip_cliente VARCHAR(45),
    -- CONTACTO RESTRICCIONES:
    CHECK (LENGTH(nombre) >= 3),                   -- R1: Nombre mínimo 3 caracteres
    CHECK (email LIKE '%@%.%'),                    -- R2: Email con formato válido
    CHECK (LENGTH(mensaje) >= 5)                   -- R3: Mensaje mínimo 5 caracteres
);