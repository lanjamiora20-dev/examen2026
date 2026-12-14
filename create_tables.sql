CREATE TABLE Motos (
    id INTEGER PRIMARY KEY AUTOINCREMENT ,
    immatriculation TEXT NOT NULL,
    versementMin REAL NOT NULL
);

CREATE TABLE Livreurs (
    id INTEGER PRIMARY KEY AUTOINCREMENT ,
    nom TEXT NOT NULL ,
    prenoms TEXT NOT NULL
);

CREATE TABLE Depots (
    id INTEGER PRIMARY KEY AUTOINCREMENT ,
    nom TEXT NOT NULL
);

CREATE TABLE ZonesLivraison (
    id INTEGER PRIMARY KEY AUTOINCREMENT ,
    lieu TEXT NOT NULL
);

CREATE TABLE Tournee (
    id INTEGER PRIMARY KEY AUTOINCREMENT ,
    idMoto INTEGER NOT NULL,
    idLivreur INTEGER NOT NULL,
    idDepot INTEGER NOT NULL,
    idZoneLivraison INTEGER NOT NULL,
    dateDebut TEXT NOT NULL,
    dateFin TEXT NOT NULL,
    heureDebut TIME NOT NULL,
    heureFin TIME NOT NULL,
    recette REAL NOT NULL,
    carburant REAL NOT NULL,
    FOREIGN KEY (idMoto) REFERENCES Moto(id),
    FOREIGN KEY (idLivreur) REFERENCES Livreur(id),
    FOREIGN KEY (idDepot) REFERENCES Depot(id),
    FOREIGN KEY (idZoneLivraison) REFERENCES ZoneLivraison(id)
);

CREATE TABLE Trajets (
    id INTEGER PRIMARY KEY AUTOINCREMENT ,
    idDepot INTEGER NOT NULL,
    idZoneLivraison INTEGER NOT NULL,
    distance REAL NOT NULL,
    FOREIGN KEY (idDepot) REFERENCES Depots(id),
    FOREIGN KEY (idZoneLivraison) REFERENCES ZonesLivraison(id),
    UNIQUE(idDepot, idZoneLivraison)
);

CREATE TABLE salaire(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    versement INTEGER NOT NULL,
    pourcentage1 REAL NOT NULL DEFAULT 25,
    pourcentage2 REAL NOT NULL DEFAULT 8,
    dateDebut TEXT NOT NULL,
    dateFin TEXT NOT NULL
);

CREATE TABLE Panne (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    idMoto INTEGER NOT NULL,
    dateDebut TEXT NOT NULL,
    dateFin TEXT NOT NULL,
    description TEXT,
    FOREIGN KEY (idMoto) REFERENCES Moto(id)
);