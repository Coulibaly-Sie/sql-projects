-- Base de donnees : Reservation Hotel

CREATE DATABASE IF NOT EXISTS hotel;
USE hotel;

CREATE TABLE chambres (
    numero       INT PRIMARY KEY,
    type         ENUM('simple','double','suite','familiale') NOT NULL,
    prix_nuit    DECIMAL(8,2) NOT NULL,
    etage        TINYINT NOT NULL,
    disponible   BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_prix CHECK (prix_nuit > 0)
);

CREATE TABLE clients (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    nom     VARCHAR(100) NOT NULL,
    prenom  VARCHAR(100) NOT NULL,
    tel     VARCHAR(20),
    email   VARCHAR(150) NOT NULL UNIQUE,
    pays    VARCHAR(80) DEFAULT 'France'
);

CREATE TABLE reservations (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    client_id     INT NOT NULL,
    chambre_id    INT NOT NULL,
    date_arrivee  DATE NOT NULL,
    date_depart   DATE NOT NULL,
    nb_personnes  TINYINT NOT NULL DEFAULT 1,
    statut        ENUM('confirmee','annulee','terminee','en_attente') NOT NULL DEFAULT 'en_attente',
    montant_total DECIMAL(10,2),
    CONSTRAINT fk_res_client  FOREIGN KEY (client_id)  REFERENCES clients(id)  ON DELETE RESTRICT,
    CONSTRAINT fk_res_chambre FOREIGN KEY (chambre_id) REFERENCES chambres(numero) ON DELETE RESTRICT,
    CONSTRAINT chk_dates_res  CHECK (date_depart > date_arrivee)
);

CREATE INDEX idx_res_client   ON reservations(client_id);
CREATE INDEX idx_res_chambre  ON reservations(chambre_id);
CREATE INDEX idx_res_dates    ON reservations(date_arrivee, date_depart);

CREATE TABLE paiements (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    date_paiement  DATE NOT NULL DEFAULT (CURRENT_DATE),
    montant        DECIMAL(10,2) NOT NULL,
    moyen          ENUM('carte','especes','virement','cheque') NOT NULL DEFAULT 'carte',
    CONSTRAINT fk_paiement_res FOREIGN KEY (reservation_id) REFERENCES reservations(id) ON DELETE RESTRICT,
    CONSTRAINT chk_montant CHECK (montant > 0)
);
