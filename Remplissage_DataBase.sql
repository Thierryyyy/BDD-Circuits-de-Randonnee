-- Insérer des Randonneurs
INSERT INTO Randonneur (ID_Randonneur, nom, prenom, email, region_preferee) VALUES
(1, 'Durand', 'Alice', 'alice.durand@email.com', 'Alpes'),
(2, 'Lemoine', 'Benoît', 'benoit.lemoine@email.com', 'Pyrénées'),
(3, 'Morel', 'Claire', 'claire.morel@email.com', 'Vosges'),
(4, 'Dubois', 'David', 'david.dubois@email.com', 'Jura'),
(5, 'Bernard', 'Elodie', 'elodie.bernard@email.com', 'Alpes'),
(6, 'Garnier', 'François', 'francois.garnier@email.com', 'Corse'),
(7, 'Lambert', 'Gabrielle', 'gabrielle.lambert@email.com', 'Pyrénées'),
(8, 'Martin', 'Hugo', 'hugo.martin@email.com', 'Massif Central'),
(9, 'Roux', 'Isabelle', 'isabelle.roux@email.com', 'Jura'),
(10, 'Simon', 'Julien', 'julien.simon@email.com', 'Vosges');

-- Insérer des Circuits
INSERT INTO Circuit (ID_circuit, nom, region, distance_km, duree_estimee, difficulte) VALUES
(1, 'Sentier des Cimes', 'Alpes', 15, '04:30:00', 'Moyen'),
(2, 'Traversée des Crêtes', 'Pyrénées', 20, '06:00:00', 'Difficile'),
(3, 'Vallée Secrète', 'Jura', 10, '03:00:00', 'Facile');

-- Insérer des Points d'intérêt
INSERT INTO Point_interet (ID_point_interet, nom, description, type) VALUES
(1, 'Lac Bleu', 'Un magnifique lac daltitude.', 'Lac'),
(2, 'Cascade des Elfes', 'Une cascade cachée au fond de la forêt.', 'Cascade');

-- Insérer des Étapes
INSERT INTO Etape (ID_Etape, ID_Circuit, Nom, descirption, ordre, distance_km) VALUES
(1, 1, 'Départ du refuge', 'Départ du sentier', 1, 0),
(2, 1, 'Sommet Rocheux', 'Vue panoramique', 2, 7);

-- Insérer des Équipements
INSERT INTO Equipement (ID_equipement, nom, description) VALUES
(1, 'Sac à dos', 'Sac à dos de randonnée 30L'),
(2, 'Bâtons de marche', 'Paire de bâtons ajustables');

-- Associer des circuits à des points d'intérêt
INSERT INTO CONTENIR (ID_circuit, ID_point_interet) VALUES
(1, 1), (2, 2);

-- Associer des randonneurs à des circuits effectués
INSERT INTO EFFECTUER (ID_Randonneur, ID_circuit, note, commentaire, date_effectue) VALUES
(1, 1, 5, 'Superbe randonnée !', '2025-03-01'),
(2, 2, 4, 'Très difficile mais magnifique', '2025-02-28');

-- Associer des circuits à des étapes
INSERT INTO INCLURE (ID_circuit, ID_Etape) VALUES
(1, 1), (1, 2);

-- Associer des équipements recommandés aux circuits
INSERT INTO Recommande (ID_circuit, ID_equipement) VALUES
(1, 1), (2, 2);

-- Associer des équipements possédés aux randonneurs
INSERT INTO Possede (ID_Randonneur, ID_equipement) VALUES
(1, 1), (2, 2);