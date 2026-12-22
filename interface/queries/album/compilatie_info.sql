SELECT c.id, c.nume, c.data_lansare, c.observatii
FROM compilatii c
WHERE c.id = $1