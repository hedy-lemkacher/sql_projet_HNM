-- ON CREE LA DATA BASE
DROP DATABASE IF EXISTS GYM_HNM;
CREATE DATABASE GYM_HNM;
USE GYM_HNM;
 
--  ON CRÉE LES TABLES 
 
-- Table ADMINISTRATEUR 
CREATE TABLE ADMINISTRATEUR (
    id_admin INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    role VARCHAR(20) NOT NULL -- Ex: 'SuperAdmin' ou 'Staff'
);
 
-- Table COACH
CREATE TABLE COACH (
    id_coach INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    specialite VARCHAR(50)
);
 
-- Table MEMBRE
CREATE TABLE MEMBRE (
    id_membre INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    date_inscription DATE,
    statut VARCHAR(20),
    -- CONTRAINTE 1 : Le statut doit être soit 'ATTENTE' soit 'VALIDE'
    CHECK (statut IN ('ATTENTE', 'VALIDE'))
);
 
-- Table COURS
CREATE TABLE COURS (
    id_cours INT PRIMARY KEY AUTO_INCREMENT,
    nom_cours VARCHAR(50) NOT NULL,
    horaire DATETIME NOT NULL,
    capacite INT NOT NULL,
    id_coach INT,
    FOREIGN KEY (id_coach) REFERENCES COACH(id_coach),
    -- CONTRAINTE 2 : La capacité doit être positive
    CHECK (capacite > 0)
);
 
-- Table RESERVATION 
CREATE TABLE RESERVATION (
    id_membre INT,
    id_cours INT,
    date_resa DATE,
    PRIMARY KEY (id_membre, id_cours), -- Clé composite
    FOREIGN KEY (id_membre) REFERENCES MEMBRE(id_membre),
    FOREIGN KEY (id_cours) REFERENCES COURS(id_cours)
);
 
--  ON AJOUTE DES DONNÉES
 
-- Les Admins
INSERT INTO ADMINISTRATEUR (nom, role) VALUES 
('Hedy', 'SuperAdmin'),
('Naim', 'Staff');
 
-- Les Coachs
INSERT INTO COACH (nom, specialite) VALUES 
('Zidane', 'Cardio'),
('Arnold', 'Muscu');
 
-- Les Membres
INSERT INTO MEMBRE (nom, email, date_inscription, statut) VALUES 
('Mohamed', 'mohamed@test.com', '2025-01-01', 'VALIDE'),
('Benzema', 'kb9@test.com', '2025-02-01', 'VALIDE'),
('Inconnu', 'new@test.com', '2025-03-01', 'ATTENTE');
 
-- Les Cours
INSERT INTO COURS (nom_cours, horaire, capacite, id_coach) VALUES 
('Boxe', '2026-01-10 18:00:00', 20, 1),
('Yoga', '2026-01-11 10:00:00', 15, 2),
('Crossfit', '2026-01-12 19:00:00', 2, 1); -- Capacité de 2
 
-- Les Réservations 
INSERT INTO RESERVATION (id_membre, id_cours, date_resa) VALUES 
(1, 1, '2026-01-05'), -- Mohamed va à la Boxe
(2, 1, '2026-01-06'), -- Benzema va à la Boxe
(1, 2, '2026-01-07'); -- Mohamed va au Yoga