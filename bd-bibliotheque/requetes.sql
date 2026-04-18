USE bibliotheque;

-- 1. Livres disponibles (stock > 0)
SELECT titre, auteur, genre, stock
FROM livres
WHERE stock > 0
ORDER BY titre;

-- 2. Emprunts en cours non rendus
SELECT e.id, l.titre, m.nom, m.prenom, e.date_emprunt
FROM emprunts e
JOIN livres  l ON l.id = e.livre_id
JOIN membres m ON m.id = e.membre_id
WHERE e.rendu = FALSE
ORDER BY e.date_emprunt;

-- 3. Emprunts en retard (non rendus depuis plus de 21 jours)
SELECT m.nom, m.prenom, m.email, l.titre, e.date_emprunt,
       DATEDIFF(CURRENT_DATE, e.date_emprunt) AS jours_retard
FROM emprunts e
JOIN livres  l ON l.id = e.livre_id
JOIN membres m ON m.id = e.membre_id
WHERE e.rendu = FALSE
  AND DATEDIFF(CURRENT_DATE, e.date_emprunt) > 21
ORDER BY jours_retard DESC;

-- 4. Top emprunteurs (nombre total d'emprunts)
SELECT m.nom, m.prenom, COUNT(e.id) AS total_emprunts
FROM membres m
LEFT JOIN emprunts e ON e.membre_id = m.id
GROUP BY m.id, m.nom, m.prenom
ORDER BY total_emprunts DESC;

-- 5. Nombre de livres par genre
SELECT genre, COUNT(*) AS nb_titres, SUM(stock) AS stock_total
FROM livres
GROUP BY genre
ORDER BY nb_titres DESC;

-- 6. Historique des emprunts d'un membre (id = 1)
SELECT l.titre, l.auteur, e.date_emprunt, e.date_retour,
       CASE WHEN e.rendu THEN 'Rendu' ELSE 'En cours' END AS statut
FROM emprunts e
JOIN livres l ON l.id = e.livre_id
WHERE e.membre_id = 1
ORDER BY e.date_emprunt DESC;

-- 7. Stats par auteur : nombre de titres et stock total
SELECT auteur,
       COUNT(*)   AS nb_titres,
       SUM(stock) AS stock_total,
       AVG(stock) AS stock_moyen
FROM livres
GROUP BY auteur
ORDER BY nb_titres DESC;

-- 8. Livres jamais empruntés
SELECT l.titre, l.auteur, l.genre
FROM livres l
LEFT JOIN emprunts e ON e.livre_id = l.id
WHERE e.id IS NULL
ORDER BY l.titre;
