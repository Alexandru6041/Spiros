SELECT COUNT(*) FILTER (WHERE x.status = 'public') AS live, COUNT(*) FILTER (WHERE x.status = 'private') AS privat, COUNT(*) FILTER (WHERE x.status = 'none') AS lipsa, COUNT(*) AS total
FROM (
    SELECT COALESCE(d.status, 'none') AS status
    FROM piese p
    LEFT JOIN distribuire d ON d.piesa_id = p.id AND d.platforma_id = $1::int AND d.modalitate = 'individual'
    WHERE $2 = 'piese'

    UNION ALL

    SELECT COALESCE(d.status, 'none') AS status
    FROM album a
    LEFT JOIN distribuire_albume d ON d.album_id = a.id AND d.platforma_id = $1::int
    WHERE $2 = 'albume'

    UNION ALL

    SELECT COALESCE(d.status, 'none') AS status
    FROM compilatii c
    LEFT JOIN distribuire_compilatii d ON d.compilatie_id = c.id AND d.platforma_id = $1::int
    WHERE $2 = 'compilatii'
) x