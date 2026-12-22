SELECT a.id, a.nume, a.data_lansare, a.observatii
FROM album a
WHERE a.id = $1