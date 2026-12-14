CREATE TABLE Motos (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    immatriculation VARCHAR(50) NOT NULL,
    versementMin DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Livreurs (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nom VARCHAR(50) NOT NULL ,
    prenoms VARCHAR(50) not null 
);

CREATE TABLE Depots (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE ZonesLivraison (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    lieu VARCHAR(50) NOT NULL
);

CREATE TABLE Tournee (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    idMoto INT NOT NULL,
    idLivreur INT NOT NULL,
    idDepot INT NOT NULL,
    idZoneLivraison INT NOT NULL,
    dateDebut DATE NOT NULL,
    dateFin DATE NOT NULL,
    heureDebut TIME NOT NULL,
    heureFin TIME NOT NULL,
    recette DECIMAL(10, 2) NOT NULL,
    carburant DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (idMoto) REFERENCES Moto(id),
    FOREIGN KEY (idLivreur) REFERENCES Livreur(id),
    FOREIGN KEY (idDepot) REFERENCES Depot(id),
    FOREIGN KEY (idZoneLivraison) REFERENCES ZoneLivraison(id)
);

CREATE TABLE Trajets (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    idDepot INT NOT NULL,
    idZoneLivraison INT NOT NULL,
    distance DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (idDepot) REFERENCES Depots(id),
    FOREIGN KEY (idZoneLivraison) REFERENCES ZonesLivraison(id),
    UNIQUE(idDepot, idZoneLivraison)
);

CREATE TABLE salaire(
    id INT PRIMARY KEY AUTO_INCREMENT,
    versement INT NOT NULL,
    pourcentage1 DECIMAL NOT NULL DEFAULT 25,
    pourcentage2 DEIMAL NOT NULL DEFAULT 8,
    dateDebut DATE NOT NULL,
    dateFin DATE NOT NULL
);