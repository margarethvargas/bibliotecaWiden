CREATE TABLE usuario (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE libro (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    genero VARCHAR(50),
    anio_publicacion INT,
    isbn VARCHAR(20),
    cantidad_disponible INT NOT NULL DEFAULT 0
);

CREATE TABLE prestamo (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    usuario_id BIGINT NOT NULL,
    libro_id BIGINT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE,
    devuelto BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (libro_id) REFERENCES libro(id)
);

INSERT INTO usuario (nombre, email, telefono) VALUES
('Juan Pérez', 'juan@example.com', '123456789'),
('María García', 'maria@example.com', '987654321');

INSERT INTO libro (titulo, autor, genero, anio_publicacion, isbn, cantidad_disponible) VALUES
('Cien años de soledad', 'Gabriel García Márquez', 'Novela', 1967, '978-3-16-148410-0', 5),
('El Quijote', 'Miguel de Cervantes', 'Novela', 1605, '978-84-376-0494-7', 3);