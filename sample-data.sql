-- Online Shop Management System
-- Fictional sample data

-- 1. Customers

INSERT INTO kunde
    (kunden_id, vorname, nachname, email)
VALUES
    (1, 'Lina', 'Becker', 'lina@example.com'),
    (2, 'Adam', 'Klein', 'adam@example.com'),
    (3, 'Sara', 'Neumann', 'sara@example.com'),
    (4, 'Noah', 'Fischer', 'noah@example.com'),
    (5, 'Mia', 'Weber', 'mia@example.com');

-- 2. Products

INSERT INTO produkt
    (produkt_id, produktname, preis, lagerbestand)
VALUES
    (101, 'Laptop', 799.00, 10),
    (102, 'Tastatur', 49.90, 25),
    (103, 'Maus', 24.90, 40),
    (104, 'Monitor', 199.00, 4),
    (105, 'USB-Kabel', 9.90, 3),
    (106, 'Webcam', 59.90, 12);

-- 3. Orders

INSERT INTO bestellung
    (bestellung_id, kunden_id, bestelldatum, status)
VALUES
    (1001, 1, '2026-11-02', 'Abgeschlossen'),
    (1002, 2, '2026-11-05', 'Abgeschlossen'),
    (1003, 1, '2026-11-12', 'Abgeschlossen'),
    (1004, 3, '2026-12-01', 'Versendet'),
    (1005, 4, '2026-12-03', 'Offen'),
    (1006, 2, '2026-12-05', 'Storniert'),
    (1007, 3, '2026-12-08', 'Abgeschlossen');

-- 4. Order items

INSERT INTO bestellposition
    (bestellung_id, produkt_id, menge, einzelpreis)
VALUES
    (1001, 101, 1, 799.00),
    (1001, 103, 2, 24.90),
    (1002, 104, 1, 199.00),
    (1002, 102, 1, 49.90),
    (1003, 105, 3, 9.90),
    (1004, 102, 2, 49.90),
    (1004, 103, 1, 24.90),
    (1005, 104, 1, 199.00),
    (1006, 101, 1, 799.00),
    (1007, 103, 2, 24.90),
    (1007, 105, 2, 9.90);
