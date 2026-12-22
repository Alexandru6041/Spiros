SELECT p.id, p.titlu, COALESCE(to_char(p.durata, 'FMMI:SS'), '') AS durata,
    (SELECT string_agg(DISTINCT pa.nume, ', ' ORDER BY pa.nume) FROM piese_persoane pp JOIN parti pa ON pa.id = pp.parti_id WHERE pp.piesa_id = p.id) AS artisti
FROM album_piese ap
JOIN piese p ON p.id = ap.piesa_id
WHERE ap.album_id = $1
ORDER BY ap.id