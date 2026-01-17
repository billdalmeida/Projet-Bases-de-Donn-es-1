-- Création de la base
CREATE DATABASE IF NOT EXISTS ecole_db;
USE ecole_db;

-- Table Enseignant
CREATE TABLE Enseignant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT NULL,
    date_entree DATE NOT NULL
);

-- Table Etudiant
CREATE TABLE Etudiant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Table Promotion
CREATE TABLE Promotion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50),
    annee INT NOT NULL
);

-- Table Etudiant_Promotion (historique des promotions)
CREATE TABLE Etudiant_Promotion (
    id_etudiant INT NOT NULL,
    id_promotion INT NOT NULL,
    annee_affectation INT NOT NULL,
    PRIMARY KEY (id_etudiant, id_promotion, annee_affectation),
    FOREIGN KEY (id_etudiant) REFERENCES Etudiant(id),
    FOREIGN KEY (id_promotion) REFERENCES Promotion(id)
);

-- Table Matiere
CREATE TABLE Matiere (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

-- Table Enseignant_Matiere (relation N-N)
CREATE TABLE Enseignant_Matiere (
    id_enseignant INT NOT NULL,
    id_matiere INT NOT NULL,
    annee_affectation INT NOT NULL,
    PRIMARY KEY (id_enseignant, id_matiere, annee_affectation),
    FOREIGN KEY (id_enseignant) REFERENCES Enseignant(id),
    FOREIGN KEY (id_matiere) REFERENCES Matiere(id)
);

-- Table Note
CREATE TABLE Note (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_etudiant INT NOT NULL,
    id_matiere INT NOT NULL,
    id_enseignant INT NOT NULL,
    valeur DECIMAL(4,2) NOT NULL,
    date_publication DATE NOT NULL,
    UNIQUE (id_etudiant, id_matiere),
    FOREIGN KEY (id_etudiant) REFERENCES Etudiant(id),
    FOREIGN KEY (id_matiere) REFERENCES Matiere(id),
    FOREIGN KEY (id_enseignant) REFERENCES Enseignant(id)
);

-- Table Absence
CREATE TABLE Absence (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_etudiant INT NOT NULL,
    date_absence DATE NOT NULL,
    minutes_retard INT NOT NULL,
    justifie TINYINT(1) NOT NULL,
    FOREIGN KEY (id_etudiant) REFERENCES Etudiant(id)
);

-- Requêtes demandées

-- Liste des étudiants avec alias
SELECT nom AS last_name, prenom AS first_name FROM Etudiant;

-- Retards non justifiés > 10 minutes, triés par durée décroissante
SELECT * 
FROM Absence 
WHERE justifie = 0 AND minutes_retard > 10 
ORDER BY minutes_retard DESC;

-- Notes entre 15 et 20 publiées cette année + nom/prénom étudiant + email enseignant
SELECT 
    n.valeur,
    e.nom AS etudiant_nom,
    e.prenom AS etudiant_prenom,
    ens.email AS enseignant_email
FROM Note n
JOIN Etudiant e ON n.id_etudiant = e.id
JOIN Enseignant ens ON n.id_enseignant = ens.id
WHERE n.valeur BETWEEN 15 AND 20
  AND YEAR(n.date_publication) = YEAR(CURDATE());

-- BONUS : Insertion de données

INSERT INTO Enseignant (nom, prenom, email, date_entree)
VALUES 
('Durand', 'Alice', 'alice.durand@ecole.fr', '2020-09-01'),
('Lemoine', 'Marc', 'marc.lemoine@ecole.fr', '2021-01-15');

INSERT INTO Etudiant (nom, prenom, email)
VALUES 
('Martin', 'Jean', 'jean.martin@etudiant.fr'),
('Dupont', 'Claire', 'claire.dupont@etudiant.fr');

INSERT INTO Promotion (nom, annee)
VALUES 
('B3', 2025),
('B2', 2024);

INSERT INTO Etudiant_Promotion (id_etudiant, id_promotion, annee_affectation)
VALUES 
(1, 1, 2025),
(2, 2, 2024);

INSERT INTO Matiere (nom)
VALUES 
('Bases de données'),
('Programmation orientée objet');

INSERT INTO Enseignant_Matiere (id_enseignant, id_matiere, annee_affectation)
VALUES 
(1, 1, 2025),
(2, 2, 2025);

INSERT INTO Note (id_etudiant, id_matiere, id_enseignant, valeur, date_publication)
VALUES 
(1, 1, 1, 17.5, CURDATE()),
(2, 2, 2, 15.0, CURDATE());

INSERT INTO Absence (id_etudiant, date_absence, minutes_retard, justifie)
VALUES 
(1, '2025-10-10', 15, 0),
(2, '2025-10-12', 5, 1);
