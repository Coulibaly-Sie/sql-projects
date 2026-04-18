USE bibliotheque;

INSERT INTO livres (isbn, titre, auteur, genre, annee, stock) VALUES
('9782070360024', 'Les Misérables',              'Victor Hugo',           'Roman',       1862, 3),
('9782070413119', 'L''Étranger',                 'Albert Camus',          'Roman',       1942, 2),
('9782070360536', 'Madame Bovary',               'Gustave Flaubert',      'Roman',       1857, 2),
('9782253004226', 'Le Petit Prince',             'Antoine de Saint-Exupéry','Conte',     1943, 5),
('9782070360048', 'Notre-Dame de Paris',         'Victor Hugo',           'Roman',       1831, 2),
('9782253003496', 'Germinal',                    'Emile Zola',            'Roman',       1885, 1),
('9782070368228', 'La Nausée',                   'Jean-Paul Sartre',      'Philosophie', 1938, 2),
('9782070360062', 'Les Fleurs du mal',           'Charles Baudelaire',    'Poésie',      1857, 3),
('9782253005414', 'Bel-Ami',                     'Guy de Maupassant',     'Roman',       1885, 2),
('9782070360116', 'Voyage au bout de la nuit',   'Louis-Ferdinand Céline','Roman',       1932, 1);

INSERT INTO membres (nom, prenom, email, date_inscription) VALUES
('Dupont',   'Alice',   'alice.dupont@email.fr',   '2023-09-01'),
('Martin',   'Julien',  'julien.martin@email.fr',  '2023-10-15'),
('Bernard',  'Sophie',  'sophie.bernard@email.fr', '2024-01-10'),
('Leclerc',  'Thomas',  'thomas.leclerc@email.fr', '2024-02-20'),
('Moreau',   'Camille', 'camille.moreau@email.fr', '2024-03-05');

INSERT INTO emprunts (livre_id, membre_id, date_emprunt, date_retour, rendu) VALUES
(1, 1, '2024-03-01', '2024-03-15', TRUE),
(2, 2, '2024-03-10', '2024-03-24', TRUE),
(3, 1, '2024-03-20', NULL,         FALSE),
(4, 3, '2024-03-22', NULL,         FALSE),
(5, 4, '2024-02-01', '2024-02-15', TRUE),
(6, 2, '2024-03-25', NULL,         FALSE),
(7, 5, '2024-03-28', NULL,         FALSE),
(8, 3, '2024-01-15', '2024-01-30', TRUE);
