CREATE TABLE Libros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100),
    autor VARCHAR(100),
    precio DECIMAL(10,2)
);

-- 2 Insertar (mangas reales)
INSERT INTO Libros (titulo, autor, precio) VALUES
('Death Note', 'Tsugumi Ohba', 12.50),
('Jujutsu Kaisen', 'Gege Akutami', 14.00),
('Fairy Tail', 'Hiro Mashima', 11.75),
('Attack on Titan', 'Hajime Isayama', 13.20),
('Tokyo Ghoul', 'Sui Ishida', 15.00);

SELECT * FROM Libros;

SELECT titulo, precio FROM Libros
WHERE autor = 'Gege Akutami';

UPDATE Libros
SET precio = 10.00
WHERE titulo = 'Death Note';

DELETE FROM Libros
WHERE titulo = 'Fairy Tail';

SELECT * FROM Libros
ORDER BY precio DESC
LIMIT 5;

CREATE TABLE Ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE,
    cantidad INT,
    libro_id INT,
    FOREIGN KEY (libro_id) REFERENCES Libros(id)
);

INSERT INTO Ventas (fecha, cantidad, libro_id) VALUES
('2026-04-01', 3, 1),
('2026-04-02', 5, 2),
('2026-04-03', 2, 4);

SELECT Libros.titulo, Ventas.cantidad
FROM Libros
INNER JOIN Ventas
ON Libros.id = Ventas.libro_id;

SELECT COUNT(*) AS total_libros,
AVG(precio) AS precio_promedio
FROM Libros;