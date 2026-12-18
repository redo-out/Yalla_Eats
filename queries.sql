-- LIRE-- LIRE-- LIRE

-- show tables.
SELECT * FROM plates;

-- show only name and prcie.
SELECT nom, prix FROM plates;

-- show only name and type of cuisine.
SELECT nom,type_cuisine FROM restaurants;

-- show categories without duplicate.
SELECT DISTINCT categorie  FROM plates;

-- FILTRER-- FILTRER-- FILTRER

SELECT * FROM plats WHERE categorie = 'Dessert';

SELECT * FROM plats WHERE restaurant_id = 2;

SELECT * FROM plats WHERE temps_preparation > 45;

SELECT * FROM plats WHERE prix BETWEEN 30 AND 80;

SELECT * FROM plats WHERE nom LIKE '%pizza%';

SELECT * FROM plats WHERE categorie = 'Tajine' OR categorie = 'Pastilla' OR categorie = 'Couscous';

SELECT * FROM restaurants WHERE ouvert = 'f' AND type_cuisine = 'healthy';

-- Trier et limiter -- Trier et limiter

SELECT * FROM plats ORDER BY id DESC;
SELECT * FROM plats ORDER BY date_ajout DESC;

SELECT * FROM plats ORDER BY nombre_commandes DESC LIMIT 5;

SELECT * FROM plats ORDER BY prix ASC LIMIT 3;

SELECT * FROM plats ORDER BY categorie::text, nom;

SELECT * FROM plats ORDER BY id DESC LIMIT 10;

-- CALCULER-- CALCULER-- CALCULER

SELECT COUNT(*) FROM plats;

SELECT ROUND(AVG(PRIX),2) FROM plats;

SELECT MIN(prix), MAX(prix) FROM plats;

SELECT COUNT(*) FROM commandes;

SELECT SUM(temps_preparation / 60) FROM plats;

SELECT COUNT(*) FROM plats WHERE restaurant_id == 1;

-- REGROUPER -- REGROUPER -- REGROUPER 

