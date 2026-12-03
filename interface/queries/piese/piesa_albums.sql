SELECT al.id, al.nume
FROM Album_Piese ap
JOIN Album al ON al.id = ap.album_id
WHERE ap.piesa_id = $1
ORDER BY al.nume;