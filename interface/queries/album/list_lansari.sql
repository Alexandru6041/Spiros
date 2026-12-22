SELECT x.id, x.tip, x.nume, x.data_lansare, x.artisti, x.nr_piese, x.majore_live, x.majore_private, x.nr_minore
FROM (
    SELECT a.id, 'album' AS tip, a.nume, a.data_lansare,
        (SELECT string_agg(p.nume, ', ' ORDER BY p.nume) FROM album_persoane ap JOIN parti p ON p.id = ap.parti_id WHERE ap.album_id = a.id) AS artisti,
        (SELECT COUNT(*) FROM album_piese ap WHERE ap.album_id = a.id) AS nr_piese,
        (SELECT string_agg(pl.nume, ',' ORDER BY pl.nume) FROM distribuire_albume d JOIN platforme pl ON pl.id = d.platforma_id WHERE d.album_id = a.id AND d.status = 'public' AND pl.majora) AS majore_live,
        (SELECT string_agg(pl.nume, ',' ORDER BY pl.nume) FROM distribuire_albume d JOIN platforme pl ON pl.id = d.platforma_id WHERE d.album_id = a.id AND d.status = 'private' AND pl.majora) AS majore_private,
        (SELECT COUNT(*) FROM distribuire_albume d JOIN platforme pl ON pl.id = d.platforma_id WHERE d.album_id = a.id AND d.status IN ('public', 'private') AND NOT pl.majora) AS nr_minore
    FROM album a

    UNION ALL

    SELECT c.id, 'compilatie' AS tip, c.nume, c.data_lansare,
        (SELECT string_agg(DISTINCT pa.nume, ', ' ORDER BY pa.nume) FROM compilatii_piese cp JOIN piese_persoane pp ON pp.piesa_id = cp.piesa_id JOIN parti pa ON pa.id = pp.parti_id WHERE cp.compilatie_id = c.id) AS artisti,
        (SELECT COUNT(*) FROM compilatii_piese cp WHERE cp.compilatie_id = c.id) AS nr_piese,
        (SELECT string_agg(pl.nume, ',' ORDER BY pl.nume) FROM distribuire_compilatii d JOIN platforme pl ON pl.id = d.platforma_id WHERE d.compilatie_id = c.id AND d.status = 'public' AND pl.majora) AS majore_live,
        (SELECT string_agg(pl.nume, ',' ORDER BY pl.nume) FROM distribuire_compilatii d JOIN platforme pl ON pl.id = d.platforma_id WHERE d.compilatie_id = c.id AND d.status = 'private' AND pl.majora) AS majore_private,
        (SELECT COUNT(*) FROM distribuire_compilatii d JOIN platforme pl ON pl.id = d.platforma_id WHERE d.compilatie_id = c.id AND d.status IN ('public', 'private') AND NOT pl.majora) AS nr_minore
    FROM compilatii c
) x
WHERE ($1 = '' OR x.tip = $1)
    AND ($2 = '' OR x.nume ILIKE '%' || $2 || '%' OR x.artisti ILIKE '%' || $2 || '%'
        OR (x.tip = 'album' AND EXISTS (
            SELECT 1 FROM album_piese ap
            JOIN piese p ON p.id = ap.piesa_id
            WHERE ap.album_id = x.id AND p.titlu ILIKE '%' || $2 || '%'))
        OR (x.tip = 'album' AND EXISTS (
            SELECT 1 FROM album_piese ap
            JOIN piese_persoane pp ON pp.piesa_id = ap.piesa_id
            JOIN parti pa ON pa.id = pp.parti_id
            WHERE ap.album_id = x.id AND pa.nume ILIKE '%' || $2 || '%'))
        OR (x.tip = 'compilatie' AND EXISTS (
            SELECT 1 FROM compilatii_piese cp
            JOIN piese p ON p.id = cp.piesa_id
            WHERE cp.compilatie_id = x.id AND p.titlu ILIKE '%' || $2 || '%')))
ORDER BY x.nume