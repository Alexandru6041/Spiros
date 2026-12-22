SELECT p.id, p.nume
FROM parti p
WHERE p.tip = 'persoana' AND p.activ = true AND p.id NOT IN (SELECT parti_id FROM album_persoane WHERE album_id = $1)
ORDER BY p.nume