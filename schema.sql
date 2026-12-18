#bash

-- runing psql on docker
docker exec -it postgres psql -u postgres

CREATE DATABASE yalla_eats;

-- switch to my database
\c yalla_eats;

-- customize my own data-type
CREATE TYPE cuisine AS ENUM ('marocaine', 'italienne', 'streetfood', 'healthy', 'dessert');
CREATE TYPE categorie_type AS ENUM ('Tajine', 'Couscous', 'Pastilla', 'Pizza', 'Burger', 'Salade', 'Dessert', 'Boisson')


CREATE TABLE restaurants(id SERIAL PRIMARY KEY, nom VARCHAR NOT NULL, pseudo_gerant VARCHAR NOT NULL, type_cuisine CUISINE, ouvert BOOLEAN DEFAULT true, date_inscription DATE DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE plats(id SERIAL PRIMARY KEY, nom VARCHAR NOT NULL,categorie categorie_type NOT NULL , prix INT NOT NULL CHECK(prix > 0), temps_preparation INT NOT NULL CHECK(temps_preparation > 0), calories INT, nombre_commandes INT DEFAULT 0 CHECK(nombre_commandes > -1), date_ajout DATE DEFAULT CURRENT_TIMESTAMP, restaurant_id INT NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE);

-- table verification
\d plats;
\d restaurants;




ALTER TABLE table_name ALTER COLUMN column_name SET (whatever u want);
ALTER TABLE table_name ADD CONSTRAINT specify_constraint (column_name);