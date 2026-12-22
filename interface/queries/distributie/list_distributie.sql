SELECT x.id, x.titlu, x.artisti, x.status, x.link
FROM (
    SELECT p.id, p.titlu,
        (SELECT string_agg(DISTINCT pa.nume, ', ' ORDER BY pa.nume) FROM piese_persoane pp JOIN parti pa ON pa.id = pp.parti_id WHERE pp.piesa_id = p.id) AS artisti,
        COALESCE(d.status, 'none') AS status, d.link
    FROM piese p
    LEFT JOIN distribuire d ON d.piesa_id = p.id AND d.platforma_id = $1::int AND d.modalitate = 'individual'
    WHERE $2 = 'piese'

    UNION ALL

    SELECT a.id, a.nume,
        (SELECT string_agg(pa.nume, ', ' ORDER BY pa.nume) FROM album_persoane ap JOIN parti pa ON pa.id = ap.parti_id WHERE ap.album_id = a.id) AS artisti,
        COALESCE(d.status, 'none') AS status, d.link
    FROM album a
    LEFT JOIN distribuire_albume d ON d.album_id = a.id AND d.platforma_id = $1::int
    WHERE $2 = 'albume'

    UNION ALL

    SELECT c.id, c.nume,
        (SELECT string_agg(DISTINCT pa.nume, ', ' ORDER BY pa.nume) FROM compilatii_piese cp JOIN piese_persoane pp ON pp.piesa_id = cp.piesa_id JOIN parti pa ON pa.id = pp.parti_id WHERE cp.compilatie_id = c.id) AS artisti, COALESCE(d.status, 'none') AS status, d.link
    FROM compilatii c
    LEFT JOIN distribuire_compilatii d ON d.compilatie_id = c.id AND d.platforma_id = $1::int
    WHERE $2 = 'compilatii'
) x
WHERE ($3 = 'toate' OR ($3 = 'live' AND x.status = 'public') OR ($3 = 'privat' AND x.status = 'private') OR ($3 = 'lipsa' AND x.status = 'none'))
    AND ($4 = '' OR x.titlu ILIKE '%' || $4 || '%' OR x.artisti ILIKE '%' || $4 || '%')
ORDER BY x.titlu