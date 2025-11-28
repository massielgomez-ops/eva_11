-- =============================================
-- SCRIPT COMPLETO: ESTRUCTURA Y DATOS
-- FormularioWeb - Sistema de Fertilizantes
-- =============================================

-- =============================================
-- 1. CREACIÓN DE BASE DE DATOS Y TABLAS
-- =============================================

DROP DATABASE IF EXISTS FormularioWeb;
CREATE DATABASE FormularioWeb;
USE FormularioWeb;

-- ============ TABLAS MAESTRAS ============

CREATE TABLE usuarios (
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
    CHECK (puntos >= 0),
    CHECK (telefono IS NULL OR LENGTH(telefono) >= 9),
    CHECK (email LIKE '%@%.%'),
    CHECK (LENGTH(password) >= 5),
    CHECK (LENGTH(nombre) >= 2),
    CHECK (activo IN (0, 1))
);

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    tipo_fertilizante VARCHAR(50) NOT NULL,
    estado TINYINT DEFAULT 1,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (LENGTH(nombre) >= 3),
    CHECK (LENGTH(tipo_fertilizante) >= 2),
    CHECK (estado IN (0, 1))
);

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    categoria_id INT,
    stock INT DEFAULT 0,
    imagen_url VARCHAR(500),
    activo TINYINT DEFAULT 1,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    CHECK (precio > 0),
    CHECK (stock >= 0),
    CHECK (LENGTH(nombre) >= 3),
    CHECK (activo IN (0, 1)),
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

-- ============ TABLAS TRANSACCIONALES ============

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    nombre_cliente VARCHAR(100) NOT NULL,
    email_cliente VARCHAR(100) NOT NULL,
    telefono_cliente VARCHAR(20) NOT NULL,
    direccion_cliente TEXT NOT NULL,
    metodo_pago ENUM('tarjeta','efectivo','yape','plin') NOT NULL,
    fecha_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL,
    estado ENUM('pendiente','confirmado','enviado','entregado','cancelado') DEFAULT 'pendiente',
    datos_pedido TEXT,
    CHECK (total > 0),
    CHECK (LENGTH(telefono_cliente) >= 9),
    CHECK (email_cliente LIKE '%@%.%'),
    CHECK (LENGTH(nombre_cliente) >= 3),
    CHECK (LENGTH(direccion_cliente) >= 5),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL
);

CREATE TABLE pedido_detalle (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) GENERATED ALWAYS AS (cantidad * precio_unitario) STORED,
    CHECK (cantidad > 0),
    CHECK (precio_unitario > 0),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE
);

CREATE TABLE direcciones (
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
    CHECK (LENGTH(calle) >= 3),
    CHECK (LENGTH(ciudad) >= 3),
    CHECK (LENGTH(pais) >= 2),
    CHECK (es_principal IN (0, 1)),
    CHECK (alias IS NULL OR LENGTH(alias) >= 2),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

CREATE TABLE resenas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    producto_id INT NOT NULL,
    calificacion INT NOT NULL,
    comentario TEXT,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    CHECK (calificacion BETWEEN 1 AND 5),
    CHECK (comentario IS NULL OR LENGTH(comentario) >= 5),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE
);

CREATE TABLE lista_deseos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    producto_id INT NOT NULL,
    fecha_agregado DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_usuario_producto (usuario_id, producto_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE
);

CREATE TABLE preferencias_notificacion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    email_notificaciones TINYINT DEFAULT 1,
    sms_notificaciones TINYINT DEFAULT 0,
    emails_promocionales TINYINT DEFAULT 1,
    fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CHECK (email_notificaciones IN (0, 1)),
    CHECK (sms_notificaciones IN (0, 1)),
    CHECK (emails_promocionales IN (0, 1)),
    UNIQUE KEY unique_usuario (usuario_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

CREATE TABLE contactos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    mensaje TEXT NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    ip_cliente VARCHAR(45),
    CHECK (LENGTH(nombre) >= 3),
    CHECK (email LIKE '%@%.%'),
    CHECK (LENGTH(mensaje) >= 5)
);

-- =============================================
-- 2. INSERCIÓN DE DATOS - 10 REGISTROS POR TABLA
-- =============================================

-- CATEGORIAS (10 registros)
INSERT INTO categorias (nombre, descripcion, tipo_fertilizante) VALUES
('Nitrogenados', 'Fertilizantes ricos en nitrógeno para crecimiento vegetativo', 'Nitrogenado'),
('Fosfatados', 'Fertilizantes con alto contenido de fósforo para raíces', 'Fosfatado'),
('Potásicos', 'Fertilizantes con potasio para floración y frutos', 'Potásico'),
('Complejos NPK', 'Fertilizantes balanceados con nitrógeno, fósforo y potasio', 'Complejo'),
('Orgánicos', 'Fertilizantes de origen natural y ecológicos', 'Orgánico'),
('Líquidos', 'Fertilizantes en presentación líquida para rápida absorción', 'Líquido'),
('Granulados', 'Fertilizantes en gránulos de liberación prolongada', 'Granulado'),
('Folares', 'Fertilizantes para aplicación foliar directa en hojas', 'Foliar'),
('Especializados', 'Fertilizantes para cultivos específicos', 'Especializado'),
('Microelementos', 'Fertilizantes con micronutrientes esenciales', 'Microelementos');

-- USUARIOS (10 registros)
INSERT INTO usuarios (email, telefono, password, puntos, nombre, rol) VALUES
('admin@fertilizantes.com', '987654321', 'admin123', 100, 'Administrador Principal', 'ADMIN'),
('maria.garcia@email.com', '912345678', 'password123', 85, 'María García López', 'USER'),
('carlos.rodriguez@email.com', '923456789', 'securepass', 120, 'Carlos Rodríguez', 'USER'),
('ana.martinez@email.com', '934567890', 'ana2024', 65, 'Ana Martínez Pérez', 'USER'),
('luis.gonzalez@email.com', '945678901', 'luispass', 95, 'Luis González Silva', 'USER'),
('laura.diaz@email.com', '956789012', 'laura2024', 110, 'Laura Díaz Castro', 'USER'),
('javier.lopez@email.com', '967890123', 'javierpass', 75, 'Javier López Mendoza', 'USER'),
('sofia.hernandez@email.com', '978901234', 'sofia123', 130, 'Sofía Hernández', 'USER'),
('miguel.torres@email.com', '989012345', 'miguelpass', 88, 'Miguel Torres Rojas', 'USER'),
('elena.ramirez@email.com', '990123456', 'elena2024', 102, 'Elena Ramírez Vargas', 'USER');

-- PRODUCTOS (10 registros)
INSERT INTO productos (nombre, descripcion, precio, categoria_id, stock) VALUES
('Nitrofoska Verde', 'Fertilizante nitrogenado para crecimiento rápido', 45.50, 1, 150),
('Super Fosfato Triple', 'Alto contenido de fósforo para raíces fuertes', 38.75, 2, 120),
('Potasio Sulfato', 'Potasio puro para mejor floración y frutos', 52.30, 3, 95),
('NPK 15-15-15', 'Fertilizante balanceado para todo uso', 60.00, 4, 200),
('Humus de Lombriz', 'Fertilizante orgánico 100% natural', 28.90, 5, 180),
('Fertilizante Líquido Universal', 'Absorción rápida para resultados inmediatos', 35.25, 6, 135),
('Granulado Liberación Controlada', 'Efecto prolongado hasta 3 meses', 72.40, 7, 80),
('Spray Foliar Nutriente', 'Aplicación directa en hojas para rápida acción', 41.80, 8, 160),
('Fertilizante para Orquídeas', 'Especialmente formulado para orquídeas', 55.60, 9, 75),
('Mix de Microelementos', 'Complejo de micronutrientes esenciales', 47.90, 10, 110);

-- PEDIDOS (10 registros)
INSERT INTO pedidos (usuario_id, nombre_cliente, email_cliente, telefono_cliente, direccion_cliente, metodo_pago, total, estado) VALUES
(2, 'María García López', 'maria.garcia@email.com', '912345678', 'Av. Los Jardines 123, Lima', 'tarjeta', 145.50, 'entregado'),
(3, 'Carlos Rodríguez', 'carlos.rodriguez@email.com', '923456789', 'Calle Las Flores 456, Arequipa', 'efectivo', 92.75, 'enviado'),
(4, 'Ana Martínez Pérez', 'ana.martinez@email.com', '934567890', 'Jr. Los Olivos 789, Trujillo', 'yape', 183.20, 'confirmado'),
(5, 'Luis González Silva', 'luis.gonzalez@email.com', '945678901', 'Urbanización San Juan 321, Chiclayo', 'tarjeta', 76.90, 'pendiente'),
(6, 'Laura Díaz Castro', 'laura.diaz@email.com', '956789012', 'Av. Parque 654, Piura', 'plin', 210.45, 'entregado'),
(7, 'Javier López Mendoza', 'javier.lopez@email.com', '967890123', 'Calle Los Pinos 987, Cusco', 'efectivo', 128.30, 'enviado'),
(8, 'Sofía Hernández', 'sofia.hernandez@email.com', '978901234', 'Jr. Primavera 147, Iquitos', 'tarjeta', 95.60, 'confirmado'),
(9, 'Miguel Torres Rojas', 'miguel.torres@email.com', '989012345', 'Av. Jardines 258, Huancayo', 'yape', 167.80, 'pendiente'),
(10, 'Elena Ramírez Vargas', 'elena.ramirez@email.com', '990123456', 'Calle Las Magnolias 369, Tacna', 'tarjeta', 142.15, 'entregado'),
(2, 'María García López', 'maria.garcia@email.com', '912345678', 'Av. Los Jardines 123, Lima', 'efectivo', 88.40, 'cancelado');

-- PEDIDO_DETALLE (20 registros - 2 productos por pedido)
INSERT INTO pedido_detalle (pedido_id, producto_id, cantidad, precio_unitario) VALUES
(1, 1, 2, 45.50), (1, 3, 1, 52.30),
(2, 2, 1, 38.75), (2, 5, 2, 28.90),
(3, 4, 2, 60.00), (3, 6, 1, 35.25),
(4, 7, 1, 72.40), (4, 10, 1, 47.90),
(5, 8, 3, 41.80), (5, 9, 2, 55.60),
(6, 1, 1, 45.50), (6, 2, 2, 38.75),
(7, 3, 1, 52.30), (7, 4, 1, 60.00),
(8, 5, 3, 28.90), (8, 6, 2, 35.25),
(9, 7, 2, 72.40), (9, 8, 1, 41.80),
(10, 9, 1, 55.60), (10, 10, 1, 47.90);

-- DIRECCIONES (10 registros)
INSERT INTO direcciones (usuario_id, alias, calle, ciudad, estado, codigo_postal, pais, es_principal) VALUES
(2, 'Casa Principal', 'Av. Los Jardines 123', 'Lima', 'Lima', '15001', 'Perú', 1),
(3, 'Departamento', 'Calle Las Flores 456', 'Arequipa', 'Arequipa', '04001', 'Perú', 1),
(4, 'Casa Familiar', 'Jr. Los Olivos 789', 'Trujillo', 'La Libertad', '13001', 'Perú', 1),
(5, 'Oficina', 'Urbanización San Juan 321', 'Chiclayo', 'Lambayeque', '14001', 'Perú', 0),
(6, 'Casa', 'Av. Parque 654', 'Piura', 'Piura', '20001', 'Perú', 1),
(7, 'Casa de Campo', 'Calle Los Pinos 987', 'Cusco', 'Cusco', '08001', 'Perú', 1),
(8, 'Apartamento', 'Jr. Primavera 147', 'Iquitos', 'Loreto', '16001', 'Perú', 1),
(9, 'Casa Principal', 'Av. Jardines 258', 'Huancayo', 'Junín', '12001', 'Perú', 1),
(10, 'Departamento', 'Calle Las Magnolias 369', 'Tacna', 'Tacna', '23001', 'Perú', 1),
(2, 'Oficina Central', 'Av. La Marina 1234', 'Lima', 'Lima', '15002', 'Perú', 0);

-- RESEÑAS (10 registros)
INSERT INTO resenas (usuario_id, producto_id, calificacion, comentario) VALUES
(2, 1, 5, 'Excelente producto, mis plantas crecieron muy rápido y saludables.'),
(3, 2, 4, 'Muy bueno para fortalecer las raíces, recomiendo su uso.'),
(4, 3, 5, 'Increíble resultado en la floración de mis rosales, volveré a comprar.'),
(5, 4, 4, 'Balance perfecto para todo tipo de plantas, muy versátil.'),
(6, 5, 5, 'Me encanta que sea orgánico, mis plantas están muy saludables.'),
(7, 6, 3, 'Buen producto pero el efecto no duró mucho tiempo.'),
(8, 7, 5, 'La liberación controlada funciona perfecto, solo aplicar y olvidar.'),
(9, 8, 4, 'Rápida absorción, ideal para recuperar plantas débiles.'),
(10, 9, 5, 'Especialmente formulado y se nota, mis orquídeas florecieron hermosas.'),
(2, 10, 4, 'Completo en micronutrientes, plantas más resistentes a plagas.');

-- LISTA_DESEOS (10 registros)
INSERT INTO lista_deseos (usuario_id, producto_id) VALUES
(2, 4), (2, 7), (3, 1), (3, 9), (4, 2),
(4, 5), (5, 3), (5, 8), (6, 6), (6, 10);

-- PREFERENCIAS_NOTIFICACION (10 registros)
INSERT INTO preferencias_notificacion (usuario_id, email_notificaciones, sms_notificaciones, emails_promocionales) VALUES
(1, 1, 0, 1), (2, 1, 1, 1), (3, 1, 0, 0), (4, 1, 1, 1), (5, 0, 1, 0),
(6, 1, 0, 1), (7, 1, 1, 1), (8, 0, 0, 1), (9, 1, 1, 0), (10, 1, 0, 1);

-- CONTACTOS (10 registros)
INSERT INTO contactos (nombre, email, mensaje, ip_cliente) VALUES
('Juan Pérez', 'juan.perez@email.com', 'Hola, necesito información sobre fertilizantes para césped. ¿Cuál me recomiendan?', '192.168.1.100'),
('María López', 'maria.lopez@email.com', 'Buen día, quisiera saber si tienen descuentos por compras al por mayor.', '192.168.1.101'),
('Carlos Ruiz', 'carlos.ruiz@email.com', 'Consulta: ¿Realizan envíos a provincia? ¿Qué costo tiene?', '192.168.1.102'),
('Ana Torres', 'ana.torres@email.com', 'Hola, tengo problemas con mis rosales, necesito asesoría profesional.', '192.168.1.103'),
('Luis Medina', 'luis.medina@email.com', 'Solicito catálogo completo de productos orgánicos que tengan disponible.', '192.168.1.104'),
('Sofía Castro', 'sofia.castro@email.com', 'Buenas tardes, ¿ofrecen cursos o talleres sobre fertilización?', '192.168.1.105'),
('Miguel Ángel', 'miguel.angel@email.com', 'Consulta sobre garantía de los productos y política de devoluciones.', '192.168.1.106'),
('Elena Ramos', 'elena.ramos@email.com', 'Necesito recomendaciones para fertilizar huerto familiar de vegetales.', '192.168.1.107'),
('Javier Solís', 'javier.solis@email.com', '¿Tienen fertilizantes específicos para plantas tropicales?', '192.168.1.108'),
('Laura Mendoza', 'laura.mendoza@email.com', 'Información sobre programas de fidelidad y acumulación de puntos.', '192.168.1.109');

-- =============================================
-- 3. OPERACIONES CRUD COMPLETAS
-- =============================================

-- 🔷 CRUD PARA TABLAS MAESTRAS

-- USUARIOS CRUD
-- CREATE
INSERT INTO usuarios (email, telefono, password, nombre, rol) 
VALUES ('nuevo@email.com', '991234567', 'nuevopass', 'Nuevo Usuario', 'USER');

-- READ
SELECT * FROM usuarios WHERE activo = 1 ORDER BY fecha_registro DESC;

-- UPDATE
UPDATE usuarios 
SET puntos = puntos + 10, telefono = '992345678' 
WHERE id = 2;

-- DELETE (Soft Delete)
UPDATE usuarios SET activo = 0 WHERE id = 5;

-- CATEGORIAS CRUD
-- CREATE
INSERT INTO categorias (nombre, descripcion, tipo_fertilizante) 
VALUES ('Nueva Categoría', 'Descripción de nueva categoría', 'Nuevo Tipo');

-- READ
SELECT c.*, COUNT(p.id) as total_productos 
FROM categorias c 
LEFT JOIN productos p ON c.id = p.categoria_id 
WHERE c.estado = 1 
GROUP BY c.id;

-- UPDATE
UPDATE categorias 
SET descripcion = 'Descripción actualizada', tipo_fertilizante = 'Actualizado' 
WHERE id = 3;

-- DELETE (Soft Delete)
UPDATE categorias SET estado = 0 WHERE id = 4;

-- PRODUCTOS CRUD
-- CREATE
INSERT INTO productos (nombre, descripcion, precio, categoria_id, stock) 
VALUES ('Nuevo Producto', 'Descripción del nuevo producto', 75.50, 2, 100);

-- READ
SELECT p.*, c.nombre as categoria_nombre 
FROM productos p 
INNER JOIN categorias c ON p.categoria_id = c.id 
WHERE p.activo = 1;

-- UPDATE
UPDATE productos 
SET precio = 68.90, stock = stock + 50 
WHERE id = 3;

-- DELETE (Soft Delete)
UPDATE productos SET activo = 0 WHERE id = 6;

-- 🔷 CRUD PARA TABLAS TRANSACCIONALES

-- PEDIDOS CRUD
-- CREATE
INSERT INTO pedidos (usuario_id, nombre_cliente, email_cliente, telefono_cliente, direccion_cliente, metodo_pago, total, estado) 
VALUES (3, 'Nuevo Cliente', 'cliente@email.com', '993456789', 'Nueva Dirección 123', 'tarjeta', 150.75, 'pendiente');

-- READ
SELECT p.*, u.nombre as usuario_nombre 
FROM pedidos p 
LEFT JOIN usuarios u ON p.usuario_id = u.id 
ORDER BY p.fecha_pedido DESC;

-- UPDATE
UPDATE pedidos 
SET estado = 'entregado', total = 155.00 
WHERE id = 4;

-- DELETE
DELETE FROM pedidos WHERE id = 10;

-- PEDIDO_DETALLE CRUD
-- CREATE
INSERT INTO pedido_detalle (pedido_id, producto_id, cantidad, precio_unitario) 
VALUES (1, 2, 3, 38.75);

-- READ
SELECT pd.*, p.nombre as producto_nombre, pd.cantidad * pd.precio_unitario as subtotal
FROM pedido_detalle pd
INNER JOIN productos p ON pd.producto_id = p.id;

-- UPDATE
UPDATE pedido_detalle 
SET cantidad = 2, precio_unitario = 40.00 
WHERE id = 1;

-- DELETE
DELETE FROM pedido_detalle WHERE id = 5;

-- RESEÑAS CRUD
-- CREATE
INSERT INTO resenas (usuario_id, producto_id, calificacion, comentario) 
VALUES (3, 4, 5, 'Excelente producto, superó mis expectativas.');

-- READ
SELECT r.*, u.nombre as usuario_nombre, p.nombre as producto_nombre
FROM resenas r
INNER JOIN usuarios u ON r.usuario_id = u.id
INNER JOIN productos p ON r.producto_id = p.id;

-- UPDATE
UPDATE resenas 
SET calificacion = 4, comentario = 'Muy bueno, pero puede mejorar el empaque' 
WHERE id = 3;

-- DELETE
DELETE FROM resenas WHERE id = 7;

-- =============================================
-- 4. CONSULTAS DE REPORTES Y ESTADÍSTICAS
-- =============================================

-- Reporte de ventas por categoría
SELECT 
    c.nombre as categoria,
    COUNT(pd.id) as total_ventas,
    SUM(pd.cantidad) as unidades_vendidas,
    SUM(pd.cantidad * pd.precio_unitario) as ingreso_total
FROM pedido_detalle pd
INNER JOIN productos p ON pd.producto_id = p.id
INNER JOIN categorias c ON p.categoria_id = c.id
GROUP BY c.id, c.nombre
ORDER BY ingreso_total DESC;

-- Productos más vendidos
SELECT 
    p.nombre as producto,
    c.nombre as categoria,
    SUM(pd.cantidad) as total_vendido,
    AVG(r.calificacion) as rating_promedio
FROM productos p
INNER JOIN categorias c ON p.categoria_id = c.id
LEFT JOIN pedido_detalle pd ON p.id = pd.producto_id
LEFT JOIN resenas r ON p.id = r.producto_id
GROUP BY p.id, p.nombre, c.nombre
HAVING total_vendido > 0
ORDER BY total_vendido DESC;

-- Usuarios más activos
SELECT 
    u.nombre,
    u.email,
    u.puntos,
    COUNT(DISTINCT p.id) as total_pedidos,
    COUNT(DISTINCT r.id) as total_resenas,
    COUNT(DISTINCT ld.producto_id) as productos_lista_deseos
FROM usuarios u
LEFT JOIN pedidos p ON u.id = p.usuario_id
LEFT JOIN resenas r ON u.id = r.usuario_id
LEFT JOIN lista_deseos ld ON u.id = ld.usuario_id
WHERE u.activo = 1
GROUP BY u.id, u.nombre, u.email, u.puntos
ORDER BY total_pedidos DESC, u.puntos DESC;

-- Ventas por método de pago
SELECT 
    metodo_pago,
    COUNT(*) as total_pedidos,
    SUM(total) as ingreso_total,
    AVG(total) as promedio_venta
FROM pedidos
GROUP BY metodo_pago
ORDER BY ingreso_total DESC;

-- Productos en lista de deseos más populares
SELECT 
    p.nombre as producto,
    COUNT(ld.id) as veces_en_lista_deseos,
    p.precio
FROM productos p
INNER JOIN lista_deseos ld ON p.id = ld.producto_id
GROUP BY p.id, p.nombre, p.precio
ORDER BY veces_en_lista_deseos DESC;

-- =============================================
-- 5. CONSULTAS AVANZADAS CON JOINS
-- =============================================

-- Detalle completo de pedidos con información de usuarios y productos
SELECT 
    ped.id as pedido_id,
    ped.fecha_pedido,
    u.nombre as cliente,
    ped.estado,
    ped.total,
    p.nombre as producto,
    pd.cantidad,
    pd.precio_unitario,
    pd.subtotal
FROM pedidos ped
INNER JOIN usuarios u ON ped.usuario_id = u.id
INNER JOIN pedido_detalle pd ON ped.id = pd.pedido_id
INNER JOIN productos p ON pd.producto_id = p.id
ORDER BY ped.fecha_pedido DESC;

-- Reseñas con información completa
SELECT 
    r.calificacion,
    r.comentario,
    r.fecha_creacion,
    u.nombre as usuario,
    p.nombre as producto,
    c.nombre as categoria
FROM resenas r
INNER JOIN usuarios u ON r.usuario_id = u.id
INNER JOIN productos p ON r.producto_id = p.id
INNER JOIN categorias c ON p.categoria_id = c.id
ORDER BY r.fecha_creacion DESC;

-- Usuarios con sus preferencias y actividades
SELECT 
    u.nombre,
    u.email,
    u.puntos,
    pn.email_notificaciones,
    pn.sms_notificaciones,
    pn.emails_promocionales,
    COUNT(DISTINCT p.id) as total_pedidos,
    COUNT(DISTINCT r.id) as total_resenas
FROM usuarios u
LEFT JOIN preferencias_notificacion pn ON u.id = pn.usuario_id
LEFT JOIN pedidos p ON u.id = p.usuario_id
LEFT JOIN resenas r ON u.id = r.usuario_id
GROUP BY u.id, u.nombre, u.email, u.puntos, pn.email_notificaciones, pn.sms_notificaciones, pn.emails_promocionales;

-- =============================================
-- 6. CONSULTAS DE VALIDACIÓN Y VERIFICACIÓN
-- =============================================

-- Verificar que todos los datos se insertaron correctamente
SELECT 
    'usuarios' as tabla, COUNT(*) as total FROM usuarios
UNION ALL SELECT 'categorias', COUNT(*) FROM categorias
UNION ALL SELECT 'productos', COUNT(*) FROM productos
UNION ALL SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL SELECT 'pedido_detalle', COUNT(*) FROM pedido_detalle
UNION ALL SELECT 'direcciones', COUNT(*) FROM direcciones
UNION ALL SELECT 'resenas', COUNT(*) FROM resenas
UNION ALL SELECT 'lista_deseos', COUNT(*) FROM lista_deseos
UNION ALL SELECT 'preferencias_notificacion', COUNT(*) FROM preferencias_notificacion
UNION ALL SELECT 'contactos', COUNT(*) FROM contactos;

-- Verificar integridad referencial
SELECT 
    'Productos sin categoría' as verificación,
    COUNT(*) as problemas
FROM productos 
WHERE categoria_id IS NULL
UNION ALL
SELECT 
    'Pedidos sin usuario',
    COUNT(*) 
FROM pedidos 
WHERE usuario_id IS NULL;

-- =============================================
-- SCRIPT COMPLETADO EXITOSAMENTE
-- =============================================

SELECT '✅ BASE DE DATOS CREADA EXITOSAMENTE' as mensaje;
SELECT '✅ ESTRUCTURA IMPLEMENTADA: 10 TABLAS' as mensaje;
SELECT '✅ DATOS INSERTADOS: 10 REGISTROS POR TABLA' as mensaje;
SELECT '✅ OPERACIONES CRUD IMPLEMENTADAS' as mensaje;
SELECT '✅ CONSULTAS DE REPORTES CONFIGURADAS' as mensaje;