USE practicas_sql;

CREATE TABLE ventas (
	id_venta INT AUTO_INCREMENT PRIMARY KEY,
    producto VARCHAR(50) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(8,2) NOT NULL,
    cantidad INT NOT NULL
);

INSERT INTO ventas (producto, categoria, precio, cantidad) VALUES
('CPU', 'Tecnología', 13000.00, 50);

/*
Total de dinero vendido por cada categoria,
pero solo mostrar las categorías que
vendieron más de $10,000
*/

SELECT categoria, SUM(precio) AS ventas
FROM ventas
GROUP BY categoria
HAVING ventas > 10000;

/*
Solo tomar en cuenta los productos cuyo
precio unitario sea mayor a $100, luego
agruparlos por categoria, y solo mostrar
las categorías cuyo total vendido sea
mayor a $5,000.
*/

SELECT categoria, SUM(precio * cantidad) AS total_ventas
FROM ventas
WHERE precio > 100
GROUP BY categoria
HAVING SUM(precio * cantidad) > 5000;

/* Tecnología debería dar 650000 *1250000* */
/* Muebles debería dar 150000 */
/* Hogar debería dar 9000 *150000* */
/* Animales debería dar 575000 */