-- DATABASE: Université

CREATE DATABASE IF NOT EXISTS universite;
USE universite;

-- CREATE TABLE: étudiants

CREATE TABLE IF NOT EXISTS etudiants (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(100)        NOT NULL,
    prenom      VARCHAR(100)        NOT NULL,
    email       VARCHAR(150)        UNIQUE NOT NULL,
    date_nais   DATE,
    filiere     VARCHAR(100),
    annee       TINYINT UNSIGNED    CHECK (annee BETWEEN 1 AND 5),
    note_moy    DECIMAL(4,2)        CHECK (note_moy BETWEEN 0 AND 20),
    inscrit_le  TIMESTAMP           DEFAULT CURRENT_TIMESTAMP
);


-- CREATE — Insert students

INSERT INTO etudiants (nom, prenom, email, date_nais, filiere, annee, note_moy)
VALUES
    ('Benali',   'Amina',   'amina.benali@univ.dz',   '2003-04-12', 'Informatique',  2, 15.75),
    ('Cherif',   'Yassine', 'yassine.cherif@univ.dz', '2002-09-30', 'Mathématiques', 3, 13.50),
    ('Mansouri', 'Sara',    'sara.mansouri@univ.dz',  '2004-01-22', 'Physique',      1, 17.00);

-- READ — Select students

-- All students
SELECT * FROM etudiants;

-- One student by ID
SELECT * FROM etudiants WHERE id = 1;

-- Filter by filière
SELECT * FROM etudiants WHERE filiere = 'Informatique';

-- Search by name (partial match)
SELECT * FROM etudiants WHERE nom LIKE '%Ben%';

-- Sort by average grade descending
SELECT nom, prenom, note_moy FROM etudiants ORDER BY note_moy DESC;

-- UPDATE — Modify a student

-- Update email
UPDATE etudiants SET email = 'new.email@univ.dz' WHERE id = 1;

-- Update year and grade
UPDATE etudiants SET annee = 3, note_moy = 16.25 WHERE id = 2;

-- DELETE — Remove a student

-- Delete by ID
DELETE FROM etudiants WHERE id = 3;

-- Delete all students in a filière (careful!)
-- DELETE FROM etudiants WHERE filiere = 'Physique';

-- BONUS — Useful queries

-- Count students per filière
SELECT filiere, COUNT(*) AS total FROM etudiants GROUP BY filiere;

-- Average grade per year
SELECT annee, AVG(note_moy) AS moyenne FROM etudiants GROUP BY annee;

-- Top student
SELECT nom, prenom, note_moy FROM etudiants ORDER BY note_moy DESC LIMIT 1;

