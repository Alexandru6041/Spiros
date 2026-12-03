UPDATE Piese SET titlu = $2, observatii = NULLIF($3, '')
WHERE id = $1;