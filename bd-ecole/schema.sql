-- Base de donnees : Gestion Ecole

CREATE DATABASE IF NOT EXISTS ecole;
USE ecole;

CREATE TABLE professeurs (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(100) NOT NULL,
    prenom      VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    specialite  VARCHAR(100)
);

CREATE TABLE matieres (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(100) NOT NULL,
    coefficient   DECIMAL(3,1) NOT NULL DEFAULT 1.0,
    heures_cours  INT NOT NULL DEFAULT 30,
    professeur_id INT,
    CONSTRAINT fk_matiere_prof FOREIGN KEY (professeur_id) REFERENCES professeurs(id) ON DELETE SET NULL,
    CONSTRAINT chk_coeff CHECK (coefficient > 0)
);

CREATE TABLE classes (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    nom      VARCHAR(50) NOT NULL UNIQUE,
    niveau   VARCHAR(20) NOT NULL,
    annee    YEAR NOT NULL
);

CREATE TABLE etudiants (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(100) NOT NULL,
    prenom      VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    date_nais   DATE,
    classe_id   INT,
    CONSTRAINT fk_etudiant_classe FOREIGN KEY (classe_id) REFERENCES classes(id) ON DELETE SET NULL
);

CREATE INDEX idx_etudiant_classe ON etudiants(classe_id);

CREATE TABLE inscriptions (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    etudiant_id  INT NOT NULL,
    classe_id    INT NOT NULL,
    annee        YEAR NOT NULL,
    CONSTRAINT fk_insc_etudiant FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE,
    CONSTRAINT fk_insc_classe   FOREIGN KEY (classe_id)   REFERENCES classes(id)   ON DELETE CASCADE,
    UNIQUE KEY uq_insc (etudiant_id, classe_id, annee)
);

CREATE TABLE notes (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    etudiant_id INT NOT NULL,
    matiere_id  INT NOT NULL,
    note        DECIMAL(4,2) NOT NULL,
    type_eval   ENUM('controle','examen','tp','projet') NOT NULL DEFAULT 'controle',
    date_eval   DATE NOT NULL,
    CONSTRAINT fk_note_etudiant FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE,
    CONSTRAINT fk_note_matiere  FOREIGN KEY (matiere_id)  REFERENCES matieres(id)  ON DELETE CASCADE,
    CONSTRAINT chk_note         CHECK (note BETWEEN 0 AND 20)
);

CREATE INDEX idx_note_etudiant ON notes(etudiant_id);
CREATE INDEX idx_note_matiere  ON notes(matiere_id);

CREATE TABLE emploi_du_temps (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    classe_id     INT NOT NULL,
    matiere_id    INT NOT NULL,
    professeur_id INT NOT NULL,
    jour          ENUM('lundi','mardi','mercredi','jeudi','vendredi') NOT NULL,
    heure_debut   TIME NOT NULL,
    heure_fin     TIME NOT NULL,
    salle         VARCHAR(20),
    CONSTRAINT fk_edt_classe   FOREIGN KEY (classe_id)     REFERENCES classes(id)     ON DELETE CASCADE,
    CONSTRAINT fk_edt_matiere  FOREIGN KEY (matiere_id)    REFERENCES matieres(id)    ON DELETE CASCADE,
    CONSTRAINT fk_edt_prof     FOREIGN KEY (professeur_id) REFERENCES professeurs(id) ON DELETE CASCADE,
    CONSTRAINT chk_heures_edt  CHECK (heure_fin > heure_debut)
);
