SELECT p.id, p.titlu
FROM piese p
WHERE p.id NOT IN (SELECT piesa_id FROM compilatii_piese WHERE compilatie_id = $1)
ORDER BY p.titlu