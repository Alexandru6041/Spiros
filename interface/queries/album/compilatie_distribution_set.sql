INSERT INTO distribuire_compilatii (compilatie_id, platforma_id, status, link)
VALUES ($1, $2, $3, NULLIF($4, ''))
ON CONFLICT (compilatie_id, platforma_id)
DO UPDATE SET status = EXCLUDED.status, link = EXCLUDED.link