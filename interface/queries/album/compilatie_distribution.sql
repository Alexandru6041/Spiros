SELECT pl.id AS platforma_id, pl.nume, pl.majora, COALESCE(d.status, 'none') AS status, d.link
FROM platforme pl
LEFT JOIN distribuire_compilatii d ON d.platforma_id = pl.id AND d.compilatie_id = $1
ORDER BY pl.majora DESC, pl.nume