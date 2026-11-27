-- Étape 4 : Création et sélection d'une base

CREATE DATABASE testdb
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE testdb;

SHOW DATABASES;
-- Étape 5 Création et peuplement d’une table


CREATE TABLE utilisateur (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  nom   VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;
INSERT INTO utilisateur (nom, email) VALUES 
('Alice Dupont', 'alice@example.com'),
('Bob Martin', 'bob@example.com'),
('Charlie Leroy', 'charlie@test.org');
SELECT * FROM utilisateur;



-- Étape 6 : Interrogation des données

-- Afficher tous les utilisateurs
SELECT * FROM utilisateur;

-- Filtrer les utilisateurs par email
SELECT nom, email
FROM utilisateur
WHERE email LIKE '%@example.com';

-- Compter le nombre total d'utilisateurs
SELECT COUNT(*) AS total_utilisateurs
FROM utilisateur;

-- Trier les utilisateurs par nom
SELECT nom, email
FROM utilisateur
ORDER BY nom ASC;

-- Afficher les deux derniers utilisateurs
SELECT nom, email
FROM utilisateur
ORDER BY id DESC
LIMIT 2;
-- Étape 7 : Mise à jour et suppression de données

-- Modifier l'email de Bob
UPDATE utilisateur
SET email = 'bob.martin@example.com'
WHERE nom = 'Bob Martin';

-- Supprimer Charlie
DELETE FROM utilisateur
WHERE nom = 'Charlie Leroy';

-- Vérifier les modifications
SELECT * FROM utilisateur;

-- Tester les transactions
START TRANSACTION;

DELETE FROM utilisateur
WHERE nom = 'Alice Dupont';

-- Annuler la suppression
ROLLBACK;

-- Vérifier que Alice est toujours présente
SELECT * FROM utilisateur;

-- Étape 8 : Gestion des index et performance

-- Création d'un index sur la colonne email
CREATE INDEX idx_email ON utilisateur(email);

-- Vérification des index
SHOW INDEX FROM utilisateur;

-- Analyse d'une requête avec EXPLAIN
EXPLAIN SELECT * FROM utilisateur
WHERE email = 'alice@example.com';

-- Suppression de l'index
DROP INDEX idx_email ON utilisateur;


-- Etape 9 : Ressources d'aide et diagnostic

HELP;
HELP SHOW DATABASES;
SHOW PROCESSLIST;

SHOW STATUS LIKE 'Threads_connected';

SHOW VARIABLES LIKE 'max_connections';


-- Etape 10 : Gestion des utilisateurs et privileges

CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'SecurePassword123!';

GRANT SELECT, INSERT, UPDATE, DELETE ON testdb.* TO 'app_user'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'app_user'@'localhost';

DROP USER 'app_user'@'localhost';


-- ETAPE 12 : NETTOYAGE


-- Suppression de la table utilisateur
USE testdb;
DROP TABLE utilisateur;

-- Suppression de la base de données
DROP DATABASE testdb;
