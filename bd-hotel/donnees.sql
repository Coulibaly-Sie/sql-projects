USE hotel;

INSERT INTO chambres (numero, type, prix_nuit, etage, disponible) VALUES
(101, 'simple',    75.00,  1, TRUE),
(102, 'simple',    75.00,  1, TRUE),
(201, 'double',   120.00,  2, TRUE),
(202, 'double',   120.00,  2, FALSE),
(203, 'double',   135.00,  2, TRUE),
(301, 'suite',    250.00,  3, TRUE),
(401, 'familiale',180.00,  4, TRUE),
(402, 'familiale',180.00,  4, FALSE);

INSERT INTO clients (nom, prenom, tel, email, pays) VALUES
('Durand',   'Marie',    '0612345678', 'marie.durand@mail.fr',    'France'),
('Lefort',   'Pierre',   '0623456789', 'pierre.lefort@mail.fr',   'France'),
('Schmidt',  'Hans',     '+4917123456','hans.schmidt@mail.de',    'Allemagne'),
('Garcia',   'Isabella', '+3491234567','isabella.garcia@mail.es', 'Espagne'),
('Johnson',  'Emily',    '+14155550101','emily.johnson@mail.com', 'USA'),
('Mbaye',    'Ousmane',  '0634567890', 'ousmane.mbaye@mail.fr',   'France');

INSERT INTO reservations (client_id, chambre_id, date_arrivee, date_depart, nb_personnes, statut, montant_total) VALUES
(1, 101, '2024-03-10', '2024-03-13', 1, 'terminee',  225.00),
(2, 201, '2024-03-15', '2024-03-18', 2, 'terminee',  360.00),
(3, 301, '2024-04-01', '2024-04-05', 2, 'confirmee', 1000.00),
(4, 203, '2024-04-10', '2024-04-12', 2, 'confirmee',  270.00),
(1, 202, '2024-04-20', '2024-04-22', 1, 'confirmee',  240.00),
(5, 401, '2024-04-25', '2024-04-30', 4, 'en_attente', 900.00),
(6, 102, '2024-05-01', '2024-05-03', 1, 'en_attente', 150.00);

INSERT INTO paiements (reservation_id, date_paiement, montant, moyen) VALUES
(1, '2024-03-10', 225.00, 'carte'),
(2, '2024-03-15', 360.00, 'carte'),
(3, '2024-03-28', 500.00, 'virement'),
(3, '2024-04-01', 500.00, 'virement'),
(4, '2024-04-10', 270.00, 'especes');
