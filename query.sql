use consomation;
SHOW DATABASES;
-- 1. Lister tous les clients.
SELECT * FROM clients ;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT date_commande, montant_total
FROM commandes
WHERE montant_total >= 100
ORDER BY montant_total DESC;


-- 3. Lister les clients qui ont une carte de fidélité.
SELECT clients.nom, clients.prenom, cartes_fidelite.numero_carte
FROM clients
INNER JOIN cartes_fidelite
ON clients.id_client = cartes_fidelite.id_client;

-- 4. Compter les commandes de chaque client, y compris les clients sans commande.

-- 5. Calculer le montant total des commandes.
SELECT SUM(montant_total) AS total_commandes
FROM commandes;

-- 6. Trouver le montant de la commande la plus chère.
SELECT MAX(montant_total) AS commande_max
FROM commandes;

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.

-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO commandes (date_commande, montant_total, id_client)
VALUES ('2026-12-18', 120.00, 1);
-- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE commandes
SET montant_total = 150.00
WHERE id_commande = 7;

-- 8c. Supprimer cette même commande.
DELETE FROM commandes
WHERE id_commande = 7;
