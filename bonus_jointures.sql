SELECT p.nom, r.typecuisine FROM plats AS p INNER JOIN
restaurants AS r ON p.restaurant_id = p.id;

SELECT p.nom,p.restaurant_id, ROUND(AVG(p.prix),2) AS avg_price FROM plats AS p INNER JOIN restaurants AS r ON p.restaurant_id = r.id GROUP BY p.nom,restaurant_id;

SELECT r.nom,p.restaurant_id FROM restaurants AS r LEFT JOIN plats AS p ON r.id = p.restaurant_id GROUP BY r.nom,p.restaurant_id HAVING p.restaurant_id IS NULL;

SELECT r.typecuisine, COUNT(r.typecuisine) FROM restaurants AS r RIGHT JOIN plats AS p ON p.restaurant_id = r.id GROUP BY typecuisine;