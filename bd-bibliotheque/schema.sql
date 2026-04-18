-- Base de donnees : Bibliotheque

CREATE DATABASE IF NOT EXISTS bibliotheque;
USE bibliotheque;

CREATE TABLE livres (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    isbn        VARCHAR(13) NOT NULL UNIQUE,
    titre       VARCHAR(255) NOT NULL,
    auteur      VARCHAR(150) NOT NULL,
    genre       VARCHAR(80),
    annee       YEAR,
    stock       INT NOT NULL DEFAULT 1,
    CONSTRAINT chk_stock CHECK (stock >= 0)
);

CREATE INDEX idx_titre  ON livres(titre);
CREATE INDEX idx_auteur ON livres(auteur);

CREATE TABLE membres (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    nom              VARCHAR(100) NOT NULL,
    prenom           VARCHAR(100) NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE emprunts (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    livre_id     INT NOT NULL,
    membre_id    INT NOT NULL,
    date_emprunt DATE NOT NULL DEFAULT (CURRENT_DATE),
    date_retour  DATE,
    rendu        BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_emprunt_livre  FOREIGN KEY (livre_id)  REFERENCES livres(id)   ON DELETE RESTRICT,
    CONSTRAINT fk_emprunt_membre FOREIGN KEY (membre_id) REFERENCES membres(id)  ON DELETE RESTRICT,
    CONSTRAINT chk_dates CHECK (date_retour IS NULL OR date_retour >= date_emprunt)
);

CREATE INDEX idx_emprunt_membre ON emprunts(membre_id);
CREATE INDEX idx_emprunt_livre  ON emprunts(livre_id);
