SELECT p.id, p.titlu, COALESCE(to_char(p.durata, 'FMMI:SS'), '') AS durata, p.observatii
FROM Piese p
WHERE p.id = $1;