DROP DATABASE IF EXISTS consomation;

-- Créer la base de données.
CREATE DATABASE consomation;
USE consomation;

-- Créer la table des clients.
CREATE TABLE clients (
    id_client INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

-- Créer la table des cartes de fidélité.
CREATE TABLE cartes_fidelite (
    id_cartes_fidelite INT PRIMARY KEY AUTO_INCREMENT,
    numero_carte VARCHAR(100) NOT NULL UNIQUE,
    date_creation DATE NOT NULL,
    id_client INT NOT NULL UNIQUE,
    FOREIGN KEY (id_client) REFERENCES clients(id_client)
);

-- Créer la table des commandes.
CREATE TABLE commandes (
    id_commande INT PRIMARY KEY AUTO_INCREMENT,
    date_commande DATE NOT NULL,
    montant_total DECIMAL(10,2) NOT NULL,
    id_client INT NOT NULL,
    FOREIGN KEY (id_client) REFERENCES clients(id_client)
);