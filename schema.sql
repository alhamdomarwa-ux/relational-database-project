-- Online Shop Management System
-- Relational Database Design

-- 1. Customer table

CREATE TABLE kunde (
    kunden_id INT NOT NULL PRIMARY KEY,
    vorname VARCHAR(50) NOT NULL,
    nachname VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Product table

CREATE TABLE produkt (
    produkt_id INT NOT NULL PRIMARY KEY,
    produktname VARCHAR(100) NOT NULL,
    preis DECIMAL(10,2) NOT NULL CHECK (preis >= 0),
    lagerbestand INT NOT NULL CHECK (lagerbestand >= 0)
);

-- 3. Order table

CREATE TABLE bestellung (
    bestellung_id INT NOT NULL PRIMARY KEY,
    kunden_id INT NOT NULL,
    bestelldatum DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (
        status IN ('Offen', 'Versendet',
                   'Abgeschlossen', 'Storniert')
    ),
    FOREIGN KEY (kunden_id)
        REFERENCES kunde(kunden_id)
);

-- 4. Order item table

CREATE TABLE bestellposition (
    bestellung_id INT NOT NULL,
    produkt_id INT NOT NULL,
    menge INT NOT NULL CHECK (menge > 0),
    einzelpreis DECIMAL(10,2) NOT NULL CHECK (einzelpreis >= 0),
    PRIMARY KEY (bestellung_id, produkt_id),
    FOREIGN KEY (bestellung_id)
        REFERENCES bestellung(bestellung_id),
    FOREIGN KEY (produkt_id)
        REFERENCES produkt(produkt_id)
);
