WITH ext AS (
    SELECT cp.piesa_id, c.valoare, c.moneda
    FROM Contracte_Piese cp
    JOIN Contracte c ON c.id = cp.contract_id
    WHERE c.tip = 'extern' AND (c.valoare > 0 OR c.referinta_factura IS NOT NULL)
)
SELECT
    p.id,
    p.titlu,
    p.durata,
    (SELECT string_agg(DISTINCT pa.nume || COALESCE(' (' || (
        SELECT a.alias FROM Aliasuri a WHERE a.parti_id = pa.id ORDER BY a.id LIMIT 1
     ) || ')', ''), ', ')
     FROM Piese_Persoane pp
     JOIN Parti pa ON pa.id = pp.parti_id
     WHERE pp.piesa_id = p.id) AS artisti,
    (SELECT string_agg(DISTINCT x.nume, ', ')
     FROM (
        SELECT co.nume
        FROM Compilatii_Piese cpi
        JOIN Compilatii co ON co.id = cpi.compilatie_id
        WHERE cpi.piesa_id = p.id
        UNION
        SELECT co.nume
        FROM Contracte_Piese ctp
        JOIN Contracte c ON c.id = ctp.contract_id AND c.tip = 'intern'
        JOIN Contracte_Compilatii cc ON cc.contract_id = c.id
        JOIN Compilatii co ON co.id = cc.compilatie_id
        WHERE ctp.piesa_id = p.id
     ) x) AS compilatie,
    (SELECT string_agg(pl.nume, ',' ORDER BY pl.nume)
     FROM Distribuire d
     JOIN Platforme pl ON pl.id = d.platforma_id
     WHERE d.piesa_id = p.id AND d.status = 'public' AND pl.majora) AS majore_live,
    (SELECT string_agg(pl.nume, ',' ORDER BY pl.nume)
     FROM Distribuire d
     JOIN Platforme pl ON pl.id = d.platforma_id
     WHERE d.piesa_id = p.id AND d.status = 'private' AND pl.majora) AS majore_private,
    (SELECT string_agg(pl.nume, ', ' ORDER BY pl.nume)
     FROM Distribuire d
     JOIN Platforme pl ON pl.id = d.platforma_id
     WHERE d.piesa_id = p.id AND d.status IN ('public', 'private') AND NOT pl.majora) AS minore_live,
    (SELECT COALESCE(SUM(e.valoare) FILTER (WHERE e.moneda = 'RON'), 0) FROM ext e WHERE e.piesa_id = p.id) AS total_ron,
    (SELECT COALESCE(SUM(e.valoare) FILTER (WHERE e.moneda = 'EUR'), 0) FROM ext e WHERE e.piesa_id = p.id) AS total_eur,
    (SELECT COUNT(*) FROM ext e WHERE e.piesa_id = p.id) AS nr_contracte
FROM Piese p
WHERE ($1 = '' OR p.titlu ILIKE '%' || $1 || '%'
    OR EXISTS (
        SELECT 1 FROM Piese_Persoane pp
        JOIN Parti pa ON pa.id = pp.parti_id
        WHERE pp.piesa_id = p.id AND (
            pa.nume ILIKE '%' || $1 || '%'
            OR EXISTS (SELECT 1 FROM Aliasuri a WHERE a.parti_id = pa.id AND a.alias ILIKE '%' || $1 || '%')))
    OR EXISTS (
        SELECT 1 FROM Compilatii_Piese cpi
        JOIN Compilatii co ON co.id = cpi.compilatie_id
        WHERE cpi.piesa_id = p.id AND co.nume ILIKE '%' || $1 || '%')
    OR EXISTS (
        SELECT 1 FROM Album_Piese ap
        JOIN Album al ON al.id = ap.album_id
        WHERE ap.piesa_id = p.id AND al.nume ILIKE '%' || $1 || '%'))
AND ($2 = '' OR CASE $3
        WHEN 'toate' THEN EXISTS (
            SELECT 1 FROM Distribuire d
            WHERE d.piesa_id = p.id AND d.platforma_id = NULLIF($2, '')::int AND d.status IN ('public', 'private') AND d.modalitate = 'individual')
        WHEN 'live' THEN EXISTS (
            SELECT 1 FROM Distribuire d
            WHERE d.piesa_id = p.id AND d.platforma_id = NULLIF($2, '')::int AND d.status = 'public')
        WHEN 'privat' THEN EXISTS (
            SELECT 1 FROM Distribuire d
            WHERE d.piesa_id = p.id AND d.platforma_id = NULLIF($2, '')::int AND d.status = 'private')
        ELSE NOT EXISTS (
            SELECT 1 FROM Distribuire d
            WHERE d.piesa_id = p.id AND d.platforma_id = NULLIF($2, '')::int AND d.status IN ('public', 'private'))
    END)
AND ($4 = '' OR ($4 = 'acoperite') = EXISTS (
        SELECT 1 FROM ext e WHERE e.piesa_id = p.id))
ORDER BY p.titlu;