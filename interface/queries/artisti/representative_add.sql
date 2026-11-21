INSERT INTO Reprezentanti (firma_id, reprezentant_id, functie)
VALUES ($1, $2, NULLIF($3, ''));