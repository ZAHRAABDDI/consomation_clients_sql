use consomation;
-- Insérer au moins 4 clients.
INSERT INTO 
clients (nom,prenom,email)
VALUES 
('Alaoui','Sara','alaouisara@gmail.com'),
('wafi','Rania','wafirania@gmail.com'),
('shimi','Anas','shimianas@gmail.com'),
('Abouali','Adam','aboualiadam@gmail.com');

-- Insérer au moins 3 cartes de fidélité.
INSERT INTO 
cartes_fidelite (numero_carte,date_creation ,id_client )
VALUES
('213456','2026-12-29',1),
('135477', '2025-11-20', 3),
('987654', '2026-10-15', 2);

-- Insérer au moins 6 commandes.
INSERT INTO commandes
 (date_commande, montant_total, id_client)
VALUES
('2026-12-01', 80.00, 2),
('2026-12-02', 150.00, 3),
('2026-12-03', 90.50, 3),
('2026-12-04', 200.00, 4),
('2026-12-05', 50.00, 4),
('2026-12-06', 120.00, 4);