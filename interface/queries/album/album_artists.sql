SELECT p.id, p.nume
FROM album_persoane ap
JOIN parti p ON p.id = ap.parti_id
WHERE ap.album_id = $1
ORDER BY p.nume