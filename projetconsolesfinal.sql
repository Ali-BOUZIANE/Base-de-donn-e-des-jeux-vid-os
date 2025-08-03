Create database Consolesfinal
Create database Laventedesconsoles4

select * from Clients
select * from Consoles
select * from Commandes
select * from Ligne_Commande
select * from Employes
select * from Employes_commandes

use Consolesfinal
use Laventedesconsoles4


-------------------------1-Creation des tables-----------------------------------
CREATE TABLE Clients (
  id INT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  adresse VARCHAR(100)
);

CREATE TABLE Consoles (
  id INT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  marque VARCHAR(50) NOT NULL,
  stock INT NOT NULL,
  prix DECIMAL(6,2) NOT NULL,
  categorie VARCHAR(50) NOT NULL
);

CREATE TABLE Commandes (
  id INT PRIMARY KEY,
  date DATE NOT NULL,
  client_id INT NOT NULL,
  employe_id INT NOT NULL,
  FOREIGN KEY (client_id) REFERENCES Clients(id),
  FOREIGN KEY (employe_id) REFERENCES Employes(id)
);

CREATE TABLE Ligne_Commande (
  id INT PRIMARY KEY,
  commande_id INT NOT NULL,
  console_id INT NOT NULL,
  quantite INT NOT NULL,
  FOREIGN KEY (commande_id) REFERENCES Commandes(id),
  FOREIGN KEY (console_id) REFERENCES Consoles(id)
);

CREATE TABLE Employes (
  id INT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  fonction VARCHAR(50) NOT NULL
);

CREATE TABLE Employes_commandes (
id INT PRIMARY KEY,
commande_id INT NOT NULL,
employe_id INT NOT NULL,
FOREIGN KEY (commande_id) REFERENCES Commandes(id),
FOREIGN KEY (employe_id) REFERENCES Employes(id)
);
-------------------------2-Ajout des contraintes d’intégrité ---------------------------------

ALTER TABLE Clients ADD CONSTRAINT clients_nom_unique UNIQUE (nom);

ALTER TABLE Consoles ADD CONSTRAINT consoles_nom_unique UNIQUE (nom);

ALTER TABLE Commandes ADD CONSTRAINT commandes_date_check CHECK (date <= GETDATE());

ALTER TABLE Ligne_Commande ADD CONSTRAINT ligne_commande_quantite_positive CHECK (quantite >= 0);

ALTER TABLE Consoles ADD CONSTRAINT consoles_stock_positif CHECK (stock >= 0);

----------------------------3-Insertion des données------------------------------------------------
INSERT INTO Clients VALUES
  (1, 'Dupont', '10 rue des Lilas'),
  (2, 'Martin', '12 avenue des Peupliers'),
  (3, 'Garcia', '5 rue du Pont'),
  (4, 'Dubois', '8 rue des Champs'),
  (5, 'Lefebvre', '3 avenue du Lac'),
  (6, 'Moreau', '14 rue du Moulin'),
  (7, 'Andre', '21 rue des Roses'),
  (8, 'Leroy', '16 avenue des Lilas'),
  (9, 'Fournier', '9 rue du Soleil'),
  (10, 'Girard', '6 avenue des Vignes');
  ---------------------------------------------------
  INSERT INTO Consoles VALUES
  (1, 'PlayStation 5', 'Sony', 50, 499.99, 'Console de salon'),
  (2, 'Xbox Series X', 'Microsoft', 30, 499.99, 'Console de salon'),
  (3, 'Nintendo Switch', 'Nintendo', 80, 329.99, 'Console portable'),
  (4, 'Nintendo Switch Lite', 'Nintendo', 100, 219.99, 'Console portable'),
  (5, 'PlayStation 4 Pro', 'Sony', 20, 399.99, 'Console de salon'),
  (6, 'Xbox One X', 'Microsoft', 10, 499.99, 'Console de salon'),
  (7, 'Nintendo 3DS', 'Nintendo', 15, 199.99, 'Console portable'),
  (8, 'PlayStation Vita', 'Sony', 5, 199.99, 'Console portable'),
  (9, 'Wii U', 'Nintendo', 5, 249.99, 'Console de salon'),
  (10, 'Xbox One S', 'Microsoft', 20, 299.99, 'Console de salon');
  ------------------------------------------------------------------
  INSERT INTO Commandes VALUES
(1, '2022-04-15', 1, 4),
(2, '2022-03-28', 2, 3),
(3, '2022-03-16', 2, 6),
(4, '2022-04-01', 2, 9),
(5, '2022-03-22', 4, 2),
(6, '2022-04-11', 9, 8),
(7, '2022-04-05', 7, 5),
(8, '2022-03-12', 3, 7),
(9, '2022-03-29', 9, 10),
(10, '2022-04-08', 5, 1);
-----------------------------------------------------------
INSERT INTO Ligne_Commande VALUES
(1, 1, 1, 2),
(2, 1, 4, 1),
(3, 2, 3, 3),
(4, 2, 2, 2),
(5, 3, 5, 1),
(6, 3, 6, 1),
(7, 4, 7, 2),
(8, 4, 9, 1),
(9, 5, 8, 1),
(10,5, 8, 3);

-------------------------------------------------------
INSERT INTO Employes VALUES
(1, 'Emma', 'Vendeur'),
(2, 'Liam', 'Vendeur'),
(3, 'Sophia', 'Vendeur'),
(4, 'Noah', 'Responsable'),
(5, 'Olivia', 'Responsable'),
(6, 'Ethan', 'Magasinier'),
(7, 'Ava', 'Magasinier'),
(8, 'William', 'Magasinier'),
(9, 'Mia', 'Comptable'),
(10, 'James', 'Comptable');
-----------------------------------------
INSERT INTO Employes_Commandes VALUES
(1, 1, 2),
(2, 2, 3),
(3, 3, 6),
(4, 4, 9),
(5, 5, 2),
(6, 6, 8),
(7, 7, 5),
(8, 8, 7),
(9, 9, 10),
(10, 10, 1);
-----------------------------4-Création de requêtes----------------------------------------
-----------------------------a-les operateurs ensemblistes---------------------------------
--une liste de toutes les consoles et tous les employés
SELECT nom, 'Console' as type FROM Consoles
UNION
SELECT nom, 'Employé' as type FROM Employes;
-------------------------------

---------------------------
--Cette requête récupère les noms des clients qui ont passé 
--des commandes et qui ont également acheté des consoles en utilisant l'opérateur INTERSECT.
SELECT c.nom FROM Clients c
INNER JOIN Commandes cmd ON c.id = cmd.client_id
INNER JOIN Ligne_Commande lc ON cmd.id = lc.commande_id
INNER JOIN Consoles con ON lc.console_id = con.id
INTERSECT
SELECT c.nom FROM Clients c
INNER JOIN Commandes cmd ON c.id = cmd.client_id
INNER JOIN Ligne_Commande lc ON cmd.id = lc.commande_id

-------------------------------

-------------------------------------
--une liste de toutes les consoles qui n'ont pas été vendues :
-------------------------------------
SELECT nom FROM Consoles
EXCEPT
SELECT con.nom FROM Consoles con
INNER JOIN Ligne_Commande lc ON con.id = lc.console_id;
-------------------------------

-----------------------------b-les operateurs uniaires---------------------------------
--Afficher tous les clients dont le nom commence par "D" :
SELECT * FROM Clients WHERE nom LIKE 'D%';
------------------------------------------
--Afficher tous les produits dont le stock est 5 :
SELECT * FROM Consoles WHERE stock = 5;
----------------------------------------
--Afficher le nom de la console la moins chère :
SELECT nom FROM Consoles WHERE prix = (SELECT MIN(prix) FROM Consoles);
-----------------------------------------

-----------------------------c-les fonctions agregats---------------------------------
--la fonction COUNT pour compter le nombre de commandes par client :
SELECT Clients.nom, COUNT(Commandes.id) AS nb_commandes
FROM Clients
JOIN Commandes ON Clients.id = Commandes.client_id
GROUP BY Clients.nom;

------------------------------------------------
-- Utilisation de la fonction MAX avec la clause HAVING pour trouver la date de la dernière commande de chaque employé apres une certaine date
SELECT Employes.nom, MAX(Commandes.date) AS derniere_commande
FROM Employes
JOIN Commandes ON Employes.id = Commandes.employe_id
GROUP BY Employes.nom
HAVING MAX(Commandes.date) > '2022-04-01';

---------------------------------
--Calculer la moyenne des prix des consoles dans une catégorie spécifique 

SELECT categorie, AVG(prix) AS prix_moyen
FROM Consoles
WHERE categorie = 'Console portable'
GROUP BY categorie;

---------------------------------------

-----------------------------d-les fonctions predefinis---------------------------------
--Compter le nombre de caractères dans le nom de chaque client :

SELECT nom, LEN(nom) AS nb_caracteres
FROM Clients;

----------------------------------------
--Sélectionner les 3 premiers caractères du nom de chaque console :
SELECT SUBSTRING(nom, 1, 3) AS trois_premiers_caracteres
FROM Consoles;
----------------------------------------
--Sélectionner les noms et les prix des consoles qui ont un prix supérieur à 500 euros, 
--en affichant uniquement les deux premières lettres du nom :

SELECT LEFT(nom, 2) AS nom2car, prix FROM Consoles WHERE prix > 200;
---------------------------------
-----------------------------e-les sous requetes---------------------------------

--Une sous-requête pour récupérer les clients qui ont passé une commande après une certaine date:
SELECT nom
FROM Clients
WHERE id IN (
  SELECT client_id
  FROM Commandes
  WHERE date > '2022-04-01'
);
----------------------------------------

--Une sous-requête pour récupérer les consoles qui ont été vendues au moins une fois :

SELECT nom
FROM Consoles
WHERE id IN (
  SELECT console_id
  FROM Ligne_Commande
);
---------------------------------------

--une sous-requête qui retourne le nombre de commandes pour chaque client :
SELECT nom, 
(SELECT COUNT(*) FROM Commandes WHERE client_id = Clients.id) AS nb_commandes 
FROM Clients;
---------------------------------------------------------------------------------------------------
------------------------------------------5-Les jointures-----------------------------------------------
--Cette requête utilise une jointure interne (INNER JOIN) pour combiner les tables Clients et Commandes 
--en fonction de la clé étrangère client_id. 

SELECT Clients.nom, Commandes.date
FROM Clients
INNER JOIN Commandes ON Clients.id = Commandes.client_id;

----------------------------------------------------------------------
--Exemple 2 - Jointure externe gauche (LEFT OUTER JOIN) :

SELECT Clients.nom, Commandes.date
FROM Clients
LEFT OUTER JOIN Commandes ON Clients.id = Commandes.client_id;

--Cette requête utilise une jointure externe gauche (LEFT OUTER JOIN) pour combiner les tables Clients et Commandes. 
--Tous les enregistrements de la table Clients sont sélectionnés, ainsi que les enregistrements 
--correspondants dans la table Commandes. Si un client n'a pas de commande correspondante, 
--la valeur NULL est renvoyée pour les colonnes de la table Commandes.
--------------------------------------------------
--Exemple 3 - Jointure externe droite (RIGHT OUTER JOIN) :

SELECT Clients.nom, Commandes.date
FROM Clients
RIGHT OUTER JOIN Commandes ON Clients.id = Commandes.client_id;

--Cette requête utilise une jointure externe droite (RIGHT OUTER JOIN) pour combiner les tables Clients et Commandes. 
--Tous les enregistrements de la table Commandes sont sélectionnés, ainsi que les enregistrements correspondants dans 
--la table Clients. Si une commande n'a pas de client correspondant, la valeur NULL est renvoyée pour les colonnes de la table Clients.
-----------------------------------------------------------
----Tous les enregistrements des deux tables sont sélectionnés, en renvoyant des valeurs NULL pour 
--les colonnes qui n'ont pas de correspondance dans l'autre table.

SELECT Clients.nom, Commandes.date
FROM Clients
FULL OUTER JOIN Commandes ON Clients.id = Commandes.client_id;




