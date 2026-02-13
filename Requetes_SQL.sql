-- Requêtes SQL demandées

SELECT * FROM Randonneur;
SELECT * FROM Circuit;
SELECT * FROM Point_interet;
SELECT * FROM Etape;
SELECT * FROM Equipement;
SELECT * FROM CONTENIR;
SELECT * FROM EFFECTUER;
SELECT * FROM INCLURE;
SELECT * FROM Recommande;
SELECT * FROM Possede;

-- 1. Sélectionner tous les circuits d'une région donnée
SELECT * FROM Circuit WHERE region = 'Occitanie';

-- 2. Afficher tous les randonneurs ayant effectué un circuit donné
SELECT Randonneur.nom, Randonneur.prenom 
FROM Randonneur 
JOIN EFFECTUER ON Randonneur.ID_Randonneur = EFFECTUER.ID_Randonneur 
WHERE EFFECTUER.ID_circuit = 1;

-- 3. Lister les points d'intérêt d'un circuit donné
SELECT Point_interet.nom, Point_interet.description 
FROM Point_interet 
JOIN CONTENIR ON Point_interet.ID_point_interet = CONTENIR.ID_point_interet 
WHERE CONTENIR.ID_circuit = 1;

-- 4. Afficher les équipements recommandés pour un circuit donné
SELECT Equipement.nom, Equipement.description 
FROM Equipement 
JOIN Recommande ON Equipement.ID_equipement = Recommande.ID_equipement 
WHERE Recommande.ID_circuit = 1;

-- 5. Afficher les circuits les mieux notés
SELECT Circuit.nom, AVG(EFFECTUER.note) AS note_moyenne 
FROM Circuit 
JOIN EFFECTUER ON Circuit.ID_circuit = EFFECTUER.ID_circuit 
GROUP BY Circuit.nom 
ORDER BY note_moyenne DESC;

-- Trouver tous les circuits dans une région donnée
SELECT * FROM Circuit WHERE region = 'Occitanie';

-- Trouver les circuits d'une difficulté spécifique
SELECT * FROM Circuit WHERE difficulte = 'Très Difficile';

-- Trouver les circuits effectués par un randonneur spécifique
SELECT * FROM EFFECTUER WHERE ID_Randonneur = 1;

-- Trouver les équipements possédés par un randonneur
SELECT * FROM Possede WHERE ID_Randonneur = 2;







