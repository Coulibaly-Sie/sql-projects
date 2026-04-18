USE ecole;

-- 1. Moyenne generale de chaque etudiant (pondéree par coefficient)
SELECT e.nom, e.prenom, cl.nom AS classe,
       ROUND(SUM(n.note * m.coefficient) / SUM(m.coefficient), 2) AS moyenne_generale
FROM etudiants e
JOIN notes    n  ON n.etudiant_id = e.id
JOIN matieres m  ON m.id = n.matiere_id
JOIN classes  cl ON cl.id = e.classe_id
GROUP BY e.id, e.nom, e.prenom, cl.nom
ORDER BY moyenne_generale DESC;

-- 2. Classement des etudiants par classe
SELECT cl.nom AS classe, e.nom, e.prenom,
       ROUND(SUM(n.note * m.coefficient) / SUM(m.coefficient), 2) AS moyenne,
       RANK() OVER (
           PARTITION BY cl.id
           ORDER BY SUM(n.note * m.coefficient) / SUM(m.coefficient) DESC
       ) AS rang
FROM etudiants e
JOIN notes    n  ON n.etudiant_id = e.id
JOIN matieres m  ON m.id = n.matiere_id
JOIN classes  cl ON cl.id = e.classe_id
GROUP BY e.id, e.nom, e.prenom, cl.id, cl.nom
ORDER BY cl.nom, rang;

-- 3. Etudiants en echec (moyenne < 10)
SELECT e.nom, e.prenom, cl.nom AS classe,
       ROUND(SUM(n.note * m.coefficient) / SUM(m.coefficient), 2) AS moyenne
FROM etudiants e
JOIN notes    n  ON n.etudiant_id = e.id
JOIN matieres m  ON m.id = n.matiere_id
JOIN classes  cl ON cl.id = e.classe_id
GROUP BY e.id, e.nom, e.prenom, cl.id, cl.nom
HAVING moyenne < 10
ORDER BY moyenne;

-- 4. Stats par matiere : moyenne, min, max, nb evaluations
SELECT m.nom AS matiere, m.coefficient,
       ROUND(AVG(n.note), 2)   AS moyenne_classe,
       MIN(n.note)             AS note_min,
       MAX(n.note)             AS note_max,
       COUNT(n.id)             AS nb_notes
FROM matieres m
JOIN notes n ON n.matiere_id = m.id
GROUP BY m.id, m.nom, m.coefficient
ORDER BY moyenne_classe DESC;

-- 5. Planning d'un professeur (id = 1)
SELECT p.nom, p.prenom,
       edt.jour, edt.heure_debut, edt.heure_fin,
       m.nom AS matiere, cl.nom AS classe, edt.salle
FROM emploi_du_temps edt
JOIN professeurs p  ON p.id = edt.professeur_id
JOIN matieres    m  ON m.id = edt.matiere_id
JOIN classes     cl ON cl.id = edt.classe_id
WHERE edt.professeur_id = 1
ORDER BY FIELD(edt.jour,'lundi','mardi','mercredi','jeudi','vendredi'), edt.heure_debut;

-- 6. Nombre d'heures de cours par classe
SELECT cl.nom AS classe,
       COUNT(*) AS nb_creneaux,
       SUM(TIMESTAMPDIFF(MINUTE, edt.heure_debut, edt.heure_fin)) / 60 AS heures_total
FROM classes cl
JOIN emploi_du_temps edt ON edt.classe_id = cl.id
GROUP BY cl.id, cl.nom
ORDER BY heures_total DESC;

-- 7. Notes par type d'evaluation et moyenne associee
SELECT m.nom AS matiere, n.type_eval,
       COUNT(*)           AS nb_notes,
       ROUND(AVG(n.note), 2) AS moyenne
FROM notes n
JOIN matieres m ON m.id = n.matiere_id
GROUP BY m.id, m.nom, n.type_eval
ORDER BY m.nom, n.type_eval;

-- 8. Etudiants sans note dans au moins une matiere de leur classe
SELECT e.nom, e.prenom, cl.nom AS classe, m.nom AS matiere_sans_note
FROM etudiants e
JOIN classes  cl ON cl.id = e.classe_id
JOIN emploi_du_temps edt ON edt.classe_id = cl.id
JOIN matieres m ON m.id = edt.matiere_id
WHERE NOT EXISTS (
    SELECT 1 FROM notes n
    WHERE n.etudiant_id = e.id AND n.matiere_id = m.id
)
ORDER BY e.nom, m.nom;
