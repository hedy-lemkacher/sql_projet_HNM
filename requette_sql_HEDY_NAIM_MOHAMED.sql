/* 
   PROJET : GESTION SALLE DE SPORT - ÉQUIPE HNM

   Récapitulatif des requêtes demandées
   */
 
USE GYM_HNM;
 
/*  A. DEUX REQUÊTES AVEC SOUS-REQUÊTES  */
 
-- 1. Trouver les membres inscrits à un cours de 'Muscu' (via la spécialité du coach)
SELECT nom FROM MEMBRE 
WHERE id_membre IN (
    SELECT id_membre FROM RESERVATION 
    WHERE id_cours IN (
        SELECT id_cours FROM COURS 
        WHERE id_coach = (SELECT id_coach FROM COACH WHERE specialite = 'Muscu')
    )
);
 
--  Trouver le nom du coach ou il y a 20 place dans le cour
select c.nom from coach c 
where c.id_coach =(select co.id_coach from cours co where co.capacite ='20');
 

/*  B. UNE REQUÊTE ENSEMBLISTE */
 
-- Liste de tous les noms de personnes (Membres + Coachs) dans la base
SELECT nom, 'Membre' as type FROM MEMBRE
UNION
SELECT nom, 'Coach' as type FROM COACH;
 
/* C. DEUX REQUÊTES AVEC JOINTURES */
 
-- 1. Afficher le planning : Nom du cours + Nom du coach
SELECT C.nom_cours, C.horaire, O.nom AS nom_coach
FROM COURS C
JOIN COACH O ON C.id_coach = O.id_coach;
 
-- 2. Historique : Ce que Mohamed a réservé
SELECT M.nom, C.nom_cours, R.date_resa
FROM MEMBRE M
JOIN RESERVATION R ON M.id_membre = R.id_membre
JOIN COURS C ON R.id_cours = C.id_cours
WHERE M.nom = 'Mohamed';
 
/* D. LEFT JOIN et RIGHT JOIN  */
 
-- 1. LEFT JOIN : Tous les coachs
SELECT O.nom, C.nom_cours
FROM COACH O
LEFT JOIN COURS C ON O.id_coach = C.id_coach;
 
-- 2. RIGHT JOIN : Tous les cours et leurs réservations
SELECT C.nom_cours, R.date_resa
FROM RESERVATION R
RIGHT JOIN COURS C ON R.id_cours = C.id_cours;
 
/*  E. LES 6 FONCTIONS D'AGRÉGATION  */
 
-- 1. COUNT : Combien de membres valides ?
SELECT COUNT(*) AS nb_membres_valides FROM MEMBRE WHERE statut = 'VALIDE';
 
-- 2. SUM : Capacité totale de la salle
SELECT SUM(capacite) AS total_places FROM COURS;
 
-- 3. AVG : Capacité moyenne des cours
SELECT AVG(capacite) AS moyenne_places FROM COURS;
 
-- 4. MIN : La date de la toute première réservation
SELECT MIN(date_resa) AS premiere_resa FROM RESERVATION;
 
-- 5. MAX : La capacité maximale d'un cours
SELECT MAX(capacite) AS max_capacite FROM COURS;
 
-- 6. GROUP_CONCAT : Affiche la liste de tous les cours proposés
-- Résultat attendu : "Boxe, Yoga, Crossfit"
SELECT GROUP_CONCAT(nom_cours SEPARATOR ', ') AS liste_cours_disponibles FROM COURS;