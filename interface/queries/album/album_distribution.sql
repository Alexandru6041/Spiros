SELECT pl.id AS platforma_id, pl.nume, pl.majora, COALESCE(d.status, 'none') AS status, d.link
FROM platforme pl
LEFT JOIN distribuire_albume d ON d.platforma_id = pl.id AND d.album_id = $1
ORDER BY pl.majora DESC, pl.nume