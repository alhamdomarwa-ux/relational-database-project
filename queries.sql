-- 1. Umsatz abgeschlossener Bestellungen

SELECT ROUND(SUM(bp.menge * bp.einzelpreis), 2)
       AS umsatz
FROM bestellposition bp
JOIN bestellung b
    ON bp.bestellung_id = b.bestellung_id
WHERE b.status = 'Abgeschlossen';

-- 2. Produkte mit niedrigem Lagerbestand

SELECT produktname, lagerbestand
FROM produkt
WHERE lagerbestand < 5
ORDER BY lagerbestand;

-- 3. Kunden mit mehreren Bestellungen

SELECT kunden_id, COUNT(*) AS anzahl
FROM bestellung
WHERE status <> 'Storniert'
GROUP BY kunden_id
HAVING COUNT(*) > 1;
