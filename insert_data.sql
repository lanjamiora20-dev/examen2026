    -- Insertion dans Motos :
INSERT INTO Motos ("immatriculation" , "versementMin") VALUES ( "3456 TBA" , 15000);
INSERT INTO Motos ("immatriculation" , "versementMin") VALUES ( "3457 TBA" , 15600);
INSERT INTO Motos ("immatriculation" , "versementMin") VALUES ( "3458 TBA" , 17800);
INSERT INTO Motos ("immatriculation" , "versementMin") VALUES ( "3459 TBA" , 1900);

    -- Insertion dans Livreurs :
INSERT INTO Livreurs ( "nom" , "prenoms") VALUES ( "LANJASOA" , "Vola" );
INSERT INTO Livreurs ( "nom" , "prenoms") VALUES ( "RAKOTO" , "Shaina" );
INSERT INTO Livreurs ( "nom" , "prenoms") VALUES ( "RABEARIVONY" , "Naivo" );
INSERT INTO Livreurs ( "nom" , "prenoms") VALUES ( "ANDRIANOMENA" , "Cedric" );

    -- Insertion dans Depots :
INSERT INTO Depots ( "nom" ) VALUES ( "DEPOT A" );
INSERT INTO Depots ( "nom" ) VALUES ( "DEPOT B" );

    -- Insertion dans Zone de livraison :
INSERT INTO ZonesLivraison ( "lieu" ) VALUES ( "Andoharanofotsy" );
INSERT INTO ZonesLivraison ( "lieu" ) VALUES ( "Ankorondrano" );
INSERT INTO ZonesLivraison ( "lieu" ) VALUES ( "Analakely" );
INSERT INTO ZonesLivraison ( "lieu" ) VALUES ( "Itaosy" );

    -- Insertion dans  tournees
-- Novembre 2026

INSERT INTO Tournee (idMoto, idLivreur, idDepot, idZoneLivraison,dateDebut, dateFin, heureDebut, heureFin, recette, carburant
) VALUES
    (1, 1, 1, 1, '2026-11-05', '2026-11-05', '07:00', '09:00', 25000, 5000),
    (2, 2, 1, 2, '2026-11-05', '2026-11-05', '09:30', '11:30', 30000, 6000),
    (3, 3, 2, 3, '2026-11-05', '2026-11-05', '13:00', '15:00', 35000, 7000),

    (1, 1, 1, 4, '2026-11-12', '2026-11-12', '07:00', '09:00', 28000, 5000),
    (2, 2, 2, 1, '2026-11-12', '2026-11-12', '09:30', '11:30', 32000, 6000),
    (3, 3, 1, 2, '2026-11-12', '2026-11-12', '13:00', '15:00', 36000, 7000);


-- Octobre 2026

INSERT INTO Tournee (idMoto, idLivreur, idDepot, idZoneLivraison,dateDebut, dateFin, heureDebut, heureFin,recette, carburant
) VALUES
(2, 2, 1, 1, '2026-10-03', '2026-10-03', '07:00', '09:00', 26000, 5000),
(3, 1, 2, 2, '2026-10-03', '2026-10-03', '09:30', '11:30', 32000, 6000),
(4, 3, 2, 3, '2026-10-03', '2026-10-03', '13:00', '15:00', 38000, 8000),

(3, 1, 1, 4, '2026-10-15', '2026-10-15', '07:00', '09:00', 40000, 9000),
(2, 2, 2, 1, '2026-10-15', '2026-10-15', '09:30', '11:30', 35000, 7000),
(4, 3, 1, 2, '2026-10-15', '2026-10-15', '13:00', '15:00', 39000, 8000);