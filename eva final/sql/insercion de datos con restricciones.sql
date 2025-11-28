/* ===========================
   INSERTS: usuarios (10)
   =========================== */
INSERT INTO usuarios (email, telefono, password, puntos, social_id, provider, nombre)
VALUES
('user1@example.com', '900111111', 'pass1', 10, NULL, NULL, 'Usuario 1'),
('user2@example.com', '900222222', 'pass2', 20, NULL, NULL, 'Usuario 2'),
('user3@example.com', '900333333', 'pass3', 30, NULL, NULL, 'Usuario 3'),
('user4@example.com', '900444444', 'pass4', 40, NULL, NULL, 'Usuario 4'),
('user5@example.com', '900555555', 'pass5', 50, NULL, NULL, 'Usuario 5'),
('user6@example.com', '900666666', 'pass6', 60, NULL, NULL, 'Usuario 6'),
('user7@example.com', '900777777', 'pass7', 70, NULL, NULL, 'Usuario 7'),
('user8@example.com', '900888888', 'pass8', 80, NULL, NULL, 'Usuario 8'),
('user9@example.com', '900999999', 'pass9', 90, NULL, NULL, 'Usuario 9'),
('user10@example.com', '900101010', 'pass10', 100, NULL, NULL, 'Usuario 10');

/* ===========================
   INSERTS: productos (10)
   =========================== */
INSERT INTO productos (nombre, descripcion, precio, categoria, stock) VALUES
('Fertilizante A', 'Mejora el crecimiento', 40.00, 'nitrogenados', 100),
('Fertilizante B', 'Aumenta producción', 45.00, 'fosfatados', 80),
('Fertilizante C', 'Potencia la raíz', 38.00, 'potasicos', 60),
('Fertilizante D', 'Mejora floración', 50.00, 'fosfatados', 90),
('Fertilizante E', 'Frutos más grandes', 55.00, 'potasicos', 70),
('Fertilizante F', 'Rápida absorción', 42.00, 'nitrogenados', 110),
('Fertilizante G', 'Alta concentración', 60.00, 'nitrogenados', 95),
('Fertilizante H', 'Ecológico', 48.00, 'fosfatados', 85),
('Fertilizante I', 'Mejor sabor', 52.00, 'potasicos', 75),
('Fertilizante J', 'Todo propósito', 47.00, 'otros', 120);

/* ===========================
   INSERTS: pedidos (10)
   =========================== */
INSERT INTO pedidos (usuario_id, nombre_cliente, email_cliente, telefono_cliente, direccion_cliente, metodo_pago, total, estado, datos_pedido) VALUES
(1, 'Cliente 1', 'cliente1@mail.com', '900111111', 'Dirección 1', 'tarjeta', 120.50, 'pendiente', '{"producto":1}'),
(2, 'Cliente 2', 'cliente2@mail.com', '900222222', 'Dirección 2', 'yape', 90.00, 'pendiente', '{"producto":2}'),
(3, 'Cliente 3', 'cliente3@mail.com', '900333333', 'Dirección 3', 'efectivo', 140.75, 'pendiente', '{"producto":3}'),
(4, 'Cliente 4', 'cliente4@mail.com', '900444444', 'Dirección 4', 'tarjeta', 80.00, 'pendiente', '{"producto":4}'),
(5, 'Cliente 5', 'cliente5@mail.com', '900555555', 'Dirección 5', 'yape', 200.00, 'pendiente', '{"producto":5}'),
(6, 'Cliente 6', 'cliente6@mail.com', '900666666', 'Dirección 6', 'efectivo', 60.00, 'pendiente', '{"producto":6}'),
(7, 'Cliente 7', 'cliente7@mail.com', '900777777', 'Dirección 7', 'tarjeta', 150.00, 'pendiente', '{"producto":7}'),
(8, 'Cliente 8', 'cliente8@mail.com', '900888888', 'Dirección 8', 'tarjeta', 40.00, 'pendiente', '{"producto":8}'),
(9, 'Cliente 9', 'cliente9@mail.com', '900999999', 'Dirección 9', 'efectivo', 75.00, 'pendiente', '{"producto":9}'),
(10, 'Cliente 10', 'cliente10@mail.com', '900101010', 'Dirección 10', 'tarjeta', 130.00, 'pendiente', '{"producto":10}');

/* ===========================
   INSERTS: direcciones (10)
   =========================== */
INSERT INTO direcciones (usuario_id, alias, calle, ciudad, estado, codigo_postal, pais, es_principal) VALUES
(1, 'Casa', 'Calle 1', 'Ciudad 1', 'Lima', '10001', 'Perú', 1),
(2, 'Casa', 'Calle 2', 'Ciudad 2', 'Lima', '10002', 'Perú', 0),
(3, 'Casa', 'Calle 3', 'Ciudad 3', 'Lima', '10003', 'Perú', 1),
(4, 'Casa', 'Calle 4', 'Ciudad 4', 'Lima', '10004', 'Perú', 0),
(5, 'Casa', 'Calle 5', 'Ciudad 5', 'Lima', '10005', 'Perú', 1),
(6, 'Casa', 'Calle 6', 'Ciudad 6', 'Lima', '10006', 'Perú', 0),
(7, 'Casa', 'Calle 7', 'Ciudad 7', 'Lima', '10007', 'Perú', 1),
(8, 'Casa', 'Calle 8', 'Ciudad 8', 'Lima', '10008', 'Perú', 0),
(9, 'Casa', 'Calle 9', 'Ciudad 9', 'Lima', '10009', 'Perú', 1),
(10, 'Casa', 'Calle 10', 'Ciudad 10', 'Lima', '10010', 'Perú', 0);

/* ===========================
   INSERTS: resenas (10)
   =========================== */
INSERT INTO resenas (usuario_id, producto_id, calificacion, comentario) VALUES
(1, 1, 5, 'Excelente'),
(2, 2, 4, 'Muy bueno'),
(3, 3, 5, 'Perfecto'),
(4, 4, 3, 'Aceptable'),
(5, 5, 4, 'Recomendado'),
(6, 6, 5, 'Muy efectivo'),
(7, 7, 4, 'Bueno'),
(8, 8, 3, 'Normal'),
(9, 9, 5, 'El mejor'),
(10, 10, 4, 'Funciona bien');

/* ===========================
   INSERTS: lista_deseos (10)
   =========================== */
INSERT INTO lista_deseos (usuario_id, producto_id) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

/* ===========================
   INSERTS: preferencias_notificacion (10)
   =========================== */
INSERT INTO preferencias_notificacion (usuario_id, email_notificaciones, sms_notificaciones, emails_promocionales) VALUES
(1,1,0,1),(2,1,0,1),(3,1,1,1),(4,1,0,1),(5,1,0,0),
(6,1,1,1),(7,1,0,1),(8,1,0,1),(9,1,1,0),(10,1,0,1);

/* ===========================
   INSERTS: contactos (10)
   =========================== */
INSERT INTO contactos (nombre, email, mensaje, ip_cliente) VALUES
('Persona 1','p1@mail.com','Mensaje 1','10.0.0.1'),
('Persona 2','p2@mail.com','Mensaje 2','10.0.0.2'),
('Persona 3','p3@mail.com','Mensaje 3','10.0.0.3'),
('Persona 4','p4@mail.com','Mensaje 4','10.0.0.4'),
('Persona 5','p5@mail.com','Mensaje 5','10.0.0.5'),
('Persona 6','p6@mail.com','Mensaje 6','10.0.0.6'),
('Persona 7','p7@mail.com','Mensaje 7','10.0.0.7'),
('Persona 8','p8@mail.com','Mensaje 8','10.0.0.8'),
('Persona 9','p9@mail.com','Mensaje 9','10.0.0.9'),
('Persona 10','p10@mail.com','Mensaje 10','10.0.0.10');