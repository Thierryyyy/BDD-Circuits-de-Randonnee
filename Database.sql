
CREATE TABLE Randonneur(
   ID_Randonneur INT,
   nom VARCHAR(50),
   prenom VARCHAR(50),
   email VARCHAR(50),
   region_preferee VARCHAR(50),
   PRIMARY KEY(ID_Randonneur)
);

CREATE TABLE Circuit(
   ID_circuit INT,
   nom VARCHAR(50),
   region VARCHAR(50),
   distance_km INT,
   duree_estimee TIME,
   difficulte VARCHAR(50),
   PRIMARY KEY(ID_circuit)
);

CREATE TABLE Point_interet(
   ID_point_interet INT,
   nom VARCHAR(50),
   description VARCHAR(500),
   type VARCHAR(50),
   PRIMARY KEY(ID_point_interet)
);

CREATE TABLE Etape(
   ID_Etape INT,
   ID_Circuit VARCHAR(50),
   Nom VARCHAR(50),
   descirption VARCHAR(50),
   ordre INT,
   distance_km INT,
   PRIMARY KEY(ID_Etape)
);

CREATE TABLE Equipement(
   ID_equipement INT,
   nom VARCHAR(50),
   description VARCHAR(500),
   PRIMARY KEY(ID_equipement)
);

CREATE TABLE CONTENIR(
   ID_circuit INT,
   ID_point_interet INT,
   PRIMARY KEY(ID_circuit, ID_point_interet),
   FOREIGN KEY(ID_circuit) REFERENCES Circuit(ID_circuit),
   FOREIGN KEY(ID_point_interet) REFERENCES Point_interet(ID_point_interet)
);

CREATE TABLE EFFECTUER(
   ID_Randonneur INT,
   ID_circuit INT,
   note INT,
   commentaire VARCHAR(500),
   date_effectue DATE,
   PRIMARY KEY(ID_Randonneur, ID_circuit),
   FOREIGN KEY(ID_Randonneur) REFERENCES Randonneur(ID_Randonneur),
   FOREIGN KEY(ID_circuit) REFERENCES Circuit(ID_circuit)
);

CREATE TABLE INCLURE(
   ID_circuit INT,
   ID_Etape INT,
   PRIMARY KEY(ID_circuit, ID_Etape),
   FOREIGN KEY(ID_circuit) REFERENCES Circuit(ID_circuit),
   FOREIGN KEY(ID_Etape) REFERENCES Etape(ID_Etape)
);

CREATE TABLE Recommande(
   ID_circuit INT,
   ID_equipement INT,
   PRIMARY KEY(ID_circuit, ID_equipement),
   FOREIGN KEY(ID_circuit) REFERENCES Circuit(ID_circuit),
   FOREIGN KEY(ID_equipement) REFERENCES Equipement(ID_equipement)
);

CREATE TABLE Possede(
   ID_Randonneur INT,
   ID_equipement INT,
   PRIMARY KEY(ID_Randonneur, ID_equipement),
   FOREIGN KEY(ID_Randonneur) REFERENCES Randonneur(ID_Randonneur),
   FOREIGN KEY(ID_equipement) REFERENCES Equipement(ID_equipement)
);