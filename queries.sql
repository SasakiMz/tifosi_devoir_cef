-- liste focaccia
SELECT * FROM focaccia
ORDER BY nom ASC;

-- total ingrédients
SELECT COUNT(*) AS total_ingredients
FROM ingredient;

-- prix moyen focaccia
SELECT AVG(prix) AS prix_moyen
FROM focaccia;

-- liste boisson
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque;

-- ingrédients raclaccia
SELECT i.nom
FROM comprend c
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia';

-- nom + nombre ingrédients --> focaccia
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom;

-- Nom focaccia qui a plus ingrédients (je n'ai pas réussi, cela m'affiche une liste avec les focaccia qui ont le plus d'ingrédients.... Navré)
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY nb_ingredients DESC;

-- liste focaccia avec de l'ail
SELECT DISTINCT f.nom
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';

-- liste ingrédients pas utilisés
SELECT i.nom
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL;

-- foccacia qui n'a pas de champignons
SELECT nom
FROM focaccia
WHERE id_focaccia NOT IN (
    SELECT c.id_focaccia
    FROM comprend c
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon');

