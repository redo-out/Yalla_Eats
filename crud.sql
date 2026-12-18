-- to add a plat to restaurant we use the reasturant primary key as the plat foreign key.

INSERT INTO plats (nom, categorie,foreign_key) VALUES ('nom', 'categorie', foreign_key);

-- to update a column on a table.
SELECT FROM plats WHERE nombre_commands = 0;
UPDATE plats SET nombre_commandes = nombre_commandes + 1 WHERE nombre_commandes = 0;

-- to update only certain cell on a plat.
SELECT FROM plats WHERE nombre_commands = 0;
UPDATE plats SET nombre_commandes = nombre_commandes + 1 WHERE plats.nom = 'Bic Mag';

-- to delete certain column on table.
SELECT FROM restaurants WHERE nom = 'shgsy';
DELETE FROM restaurants WHERE nom = 'shgsy';

