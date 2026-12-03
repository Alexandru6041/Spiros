SELECT pl.id AS platforma_id, pl.nume, pl.majora, d.id AS distribuire_id, COALESCE(d.status, 'none') AS status, d.link
FROM Platforme pl
LEFT JOIN Distribuire d ON d.platforma_id = pl.id AND d.piesa_id = $1 AND d.modalitate = 'individual'
ORDER BY pl.majora DESC, pl.nume;