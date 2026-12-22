SELECT p.id, p.titlu
FROM piese p
WHERE p.id NOT IN (SELECT piesa_id FROM album_piese WHERE album_id = $1)
ORDER BY p.titlu