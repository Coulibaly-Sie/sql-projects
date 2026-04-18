USE hotel;

-- 1. Chambres disponibles pour une periode donnee (arrivee 2024-04-15, depart 2024-04-18)
SELECT c.numero, c.type, c.prix_nuit, c.etage
FROM chambres c
WHERE c.disponible = TRUE
  AND c.numero NOT IN (
      SELECT chambre_id FROM reservations
      WHERE statut NOT IN ('annulee')
        AND date_arrivee < '2024-04-18'
        AND date_depart  > '2024-04-15'
  )
ORDER BY c.prix_nuit;

-- 2. Chiffre d'affaires mensuel (reservations terminees ou confirmees)
SELECT DATE_FORMAT(date_arrivee, '%Y-%m') AS mois,
       COUNT(*)           AS nb_reservations,
       SUM(montant_total) AS ca_total
FROM reservations
WHERE statut IN ('terminee', 'confirmee')
GROUP BY mois
ORDER BY mois;

-- 3. Taux d'occupation par chambre (reservations non annulees)
SELECT c.numero, c.type, c.prix_nuit,
       COUNT(r.id) AS nb_sejours,
       SUM(DATEDIFF(r.date_depart, r.date_arrivee)) AS nuits_occupees
FROM chambres c
LEFT JOIN reservations r ON r.chambre_id = c.numero AND r.statut != 'annulee'
GROUP BY c.numero, c.type, c.prix_nuit
ORDER BY nuits_occupees DESC;

-- 4. Clients fidelites (plus d'une reservation)
SELECT cl.nom, cl.prenom, cl.email, cl.pays,
       COUNT(r.id)           AS nb_sejours,
       SUM(r.montant_total)  AS total_depense
FROM clients cl
JOIN reservations r ON r.client_id = cl.id
GROUP BY cl.id, cl.nom, cl.prenom, cl.email, cl.pays
HAVING COUNT(r.id) > 1
ORDER BY total_depense DESC;

-- 5. Reservations en cours / a venir (non annulees, non terminees)
SELECT r.id, cl.nom, cl.prenom, c.numero AS chambre, c.type,
       r.date_arrivee, r.date_depart, r.statut, r.montant_total
FROM reservations r
JOIN clients cl ON cl.id = r.client_id
JOIN chambres c ON c.numero = r.chambre_id
WHERE r.statut IN ('confirmee', 'en_attente')
ORDER BY r.date_arrivee;

-- 6. Total des paiements vs montant reserve par reservation
SELECT r.id, cl.nom, r.montant_total,
       COALESCE(SUM(p.montant), 0)          AS total_paye,
       r.montant_total - COALESCE(SUM(p.montant), 0) AS reste_a_payer
FROM reservations r
JOIN clients cl ON cl.id = r.client_id
LEFT JOIN paiements p ON p.reservation_id = r.id
GROUP BY r.id, cl.nom, r.montant_total
ORDER BY reste_a_payer DESC;

-- 7. Revenus par type de chambre
SELECT c.type,
       COUNT(r.id)           AS nb_reservations,
       SUM(r.montant_total)  AS revenus_totaux,
       AVG(r.montant_total)  AS revenu_moyen_sejour
FROM chambres c
JOIN reservations r ON r.chambre_id = c.numero AND r.statut != 'annulee'
GROUP BY c.type
ORDER BY revenus_totaux DESC;

-- 8. Duree moyenne de sejour et prix moyen par pays client
SELECT cl.pays,
       COUNT(r.id)                                         AS nb_reservations,
       AVG(DATEDIFF(r.date_depart, r.date_arrivee))        AS duree_moy_nuits,
       AVG(r.montant_total)                                AS depense_moy
FROM clients cl
JOIN reservations r ON r.client_id = cl.id AND r.statut != 'annulee'
GROUP BY cl.pays
ORDER BY nb_reservations DESC;
