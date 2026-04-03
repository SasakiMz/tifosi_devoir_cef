CREATE DATABASE tifosi;
USE tifosi;

-- TABLE Ingredient
CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);

-- Table Focaccia
CREATE TABLE focaccia (
	id_focaccia INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL
    );

-- Table Marque
CREATE TABLE marque (
	id_marque INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
    );
    
    -- Table Boisson
CREATE TABLE boisson (
	id_boisson INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    id_marque INT,
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
    );
    
-- Table Client
CREATE TABLE client (
	id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150),
    code_postal INT
    );
    
-- Table Menu
CREATE TABLE menu (
	id_menu INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL,
    id_focaccia INT,
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    );
    
-- Table comprend (relation focaccia/ingredient)
CREATE TABLE comprend (
    id_focaccia INT,
    id_ingredient INT,
    quantite INT,
    PRIMARY KEY (id_focaccia, id_ingredient),
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia),
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
);

-- Table contient (relation menu/boisson)
CREATE TABLE contient (
id_menu INT,
id_boisson INT,
PRIMARY KEY (id_menu, id_boisson),
FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
);

-- Table achète (relation client/menu)
CREATE TABLE achete (
id_client INT,
id_menu INT,
date_achat DATE,
PRIMARY KEY (id_client, id_menu, date_achat),
FOREIGN KEY (id_client) REFERENCES client(id_client),
FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
);

