SELECT p.id, p.titlu, COALESCE(to_char(p.durata, 'FMMI:SS'), '') AS durata,
    (SELECT string_agg(DISTINCT pa.nume, ', ' ORDER BY pa.nume) FROM piese_persoane pp JOIN parti pa ON pa.id = pp.parti_id WHERE pp.piesa_id = p.id) AS artisti
FROM compilatii_piese cp
JOIN piese p ON p.id = cp.piesa_id
WHERE cp.compilatie_id = $1
ORDER BY cp.id