-- Requête n°1 : Afficher la liste des noms des focaccias par ordre alphabétique croissant | Excpected Result : Order by focaccia's name | Result = OK
SELECT * FROM `focaccia` ORDER BY `nom_focaccia`;

-- Requête n°2 : Afficher le nombre total d'ingrédients | Excpected Result : Total number of ingredients | Result = OK
SELECT COUNT(*) FROM `ingredient`;

-- Requête n°3 : Afficher le prix moyen des focaccias | Excpected Result : Average price of the focaccias | Result = OK
SELECT AVG(prix) FROM `focaccia`;

-- Requête n°4 : Afficher la liste des boissons avec leur marque, triée par nom de boisson | Excpected Result : Show drinks and their brands ordered by drinks name | Result = OK
SELECT `nom_boisson`, `nom_marque` FROM `boisson`, `marque` ORDER BY `nom_boisson`;

-- Requête n°5 : Afficher la liste des ingrédients pour une Raclaccia | Excpected Result : Ingredients lists for a Racclacia | Result = OK
SELECT f.nom_focaccia AS nom, GROUP_CONCAT(i.nom_ingredient SEPARATOR ', ') AS liste_ingredients
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE f.nom_focaccia = 'Raclaccia'
GROUP BY f.id_focaccia;

-- Requête n°6 : Afficher le nom et le nombre d'ingrédients pour chaque focaccia | Excpected Result : Name and number of ingredient for each focaccia | Result = OK
SELECT f.nom_focaccia AS nom, COUNT(c.id_ingredient) AS nombre_ingredient
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia;

-- Requête n°7 : Afficher le nom de la focaccia qui a le plus d'ingrédients | Excpected Result : Focaccia with most ingredient | Result = OK
SELECT f.nom_focaccia AS nom, COUNT(c.id_ingredient) AS total_ingredient
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia
ORDER BY total_ingredient DESC
LIMIT 1;

-- Requête n°8 : Afficher la liste des focaccia qui contiennent de l'ail | Excpected Result : Focaccias with garlic | Result = OK
SELECT f.nom_focaccia 
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE i.nom_ingredient = 'Ail';

-- Requête n°9 : Afficher la liste des ingrédients inutilisés | Excpected Result : Unused ingredient | Result = OK
SELECT i.nom_ingredient
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL;

-- Requête n°10 : Afficher la liste des focaccia qui n'ont pas de champignons | Excpected Result : Focaccias without mushrooms | Result = OK
SELECT `nom_focaccia`
FROM `focaccia`
WHERE id_focaccia NOT IN (
    SELECT c.id_focaccia
    FROM comprend c
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom_ingredient = 'Champignon'
);
