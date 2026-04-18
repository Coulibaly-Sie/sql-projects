USE ecole;

INSERT INTO professeurs (nom, prenom, email, specialite) VALUES
('Renard',   'Claire',   'c.renard@ecole.fr',   'Mathématiques'),
('Fontaine', 'Marc',     'm.fontaine@ecole.fr',  'Informatique'),
('Petit',    'Nathalie', 'n.petit@ecole.fr',     'Physique'),
('Garnier',  'Luc',      'l.garnier@ecole.fr',   'Français'),
('Vasseur',  'Anne',     'a.vasseur@ecole.fr',   'Histoire-Géo');

INSERT INTO matieres (nom, coefficient, heures_cours, professeur_id) VALUES
('Mathématiques',  4.0, 40, 1),
('Informatique',   3.0, 35, 2),
('Physique',       3.0, 32, 3),
('Français',       3.0, 36, 4),
('Histoire-Géo',   2.0, 28, 5),
('Anglais',        2.0, 30, NULL);

INSERT INTO classes (nom, niveau, annee) VALUES
('BTS-SIO-A', 'BTS',    2024),
('BTS-SIO-B', 'BTS',    2024),
('Terminale', 'Lycée',  2024);

INSERT INTO etudiants (nom, prenom, email, date_nais, classe_id) VALUES
('Diallo',    'Aminata', 'a.diallo@etud.fr',    '2003-04-12', 1),
('Bertrand',  'Hugo',    'h.bertrand@etud.fr',  '2003-07-22', 1),
('Koné',      'Fatou',   'f.kone@etud.fr',      '2004-01-08', 1),
('Lemaire',   'Paul',    'p.lemaire@etud.fr',   '2003-11-30', 2),
('Nguyen',    'Linh',    'l.nguyen@etud.fr',    '2004-03-17', 2),
('Rousseau',  'Emma',    'e.rousseau@etud.fr',  '2003-09-05', 2),
('Toure',     'Ibrahim', 'i.toure@etud.fr',     '2004-05-20', 3),
('Lambert',   'Juliette','j.lambert@etud.fr',   '2004-02-14', 3);

INSERT INTO inscriptions (etudiant_id, classe_id, annee) VALUES
(1,1,2024),(2,1,2024),(3,1,2024),
(4,2,2024),(5,2,2024),(6,2,2024),
(7,3,2024),(8,3,2024);

INSERT INTO notes (etudiant_id, matiere_id, note, type_eval, date_eval) VALUES
-- Etudiant 1 (Aminata)
(1,1,14.5,'examen','2024-01-20'),(1,2,17.0,'examen','2024-01-22'),
(1,3,12.0,'controle','2024-02-05'),(1,4,15.5,'examen','2024-01-25'),
-- Etudiant 2 (Hugo)
(2,1,8.0,'examen','2024-01-20'),(2,2,11.5,'examen','2024-01-22'),
(2,3,9.5,'controle','2024-02-05'),(2,4,13.0,'examen','2024-01-25'),
-- Etudiant 3 (Fatou)
(3,1,16.0,'examen','2024-01-20'),(3,2,14.0,'examen','2024-01-22'),
(3,3,15.0,'controle','2024-02-05'),(3,4,11.0,'examen','2024-01-25'),
-- Etudiant 4 (Paul)
(4,1,7.5,'examen','2024-01-20'),(4,2,9.0,'examen','2024-01-22'),
(4,3,8.0,'controle','2024-02-05'),(4,5,10.0,'examen','2024-01-26'),
-- Etudiant 5 (Linh)
(5,1,18.5,'examen','2024-01-20'),(5,2,19.0,'examen','2024-01-22'),
(5,3,17.0,'controle','2024-02-05'),(5,5,16.0,'examen','2024-01-26'),
-- Etudiant 6 (Emma)
(6,1,13.0,'examen','2024-01-20'),(6,2,15.0,'examen','2024-01-22'),
(6,3,14.0,'controle','2024-02-05'),(6,5,12.5,'examen','2024-01-26'),
-- Etudiant 7 (Ibrahim)
(7,1,6.0,'examen','2024-01-20'),(7,4,8.5,'examen','2024-01-25'),
(7,5,11.0,'examen','2024-01-26'),
-- Etudiant 8 (Juliette)
(8,1,15.0,'examen','2024-01-20'),(8,4,17.5,'examen','2024-01-25'),
(8,5,14.0,'examen','2024-01-26');

INSERT INTO emploi_du_temps (classe_id, matiere_id, professeur_id, jour, heure_debut, heure_fin, salle) VALUES
(1,1,1,'lundi',    '08:00','10:00','A101'),
(1,2,2,'mardi',    '10:00','12:00','Labo'),
(1,3,3,'mercredi', '08:00','10:00','A102'),
(1,4,4,'jeudi',    '14:00','16:00','A101'),
(2,1,1,'lundi',    '10:00','12:00','A103'),
(2,2,2,'mercredi', '14:00','16:00','Labo'),
(2,5,5,'vendredi', '08:00','10:00','A104'),
(3,1,1,'mardi',    '08:00','10:00','B201'),
(3,4,4,'jeudi',    '10:00','12:00','B201'),
(3,5,5,'vendredi', '10:00','12:00','B202');
