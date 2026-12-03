INSERT INTO Distribuire (piesa_id, platforma_id, modalitate, status, link)
VALUES ($1, $2, 'individual', $3, NULLIF($4, ''))
ON CONFLICT (piesa_id, platforma_id, modalitate)
DO UPDATE SET status = EXCLUDED.status, link = EXCLUDED.link;