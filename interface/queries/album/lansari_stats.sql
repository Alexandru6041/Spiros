SELECT
    (SELECT COUNT(*) FROM album) + (SELECT COUNT(*) FROM compilatii) AS total,
    (SELECT COUNT(*) FROM album) AS albume,
    (SELECT COUNT(*) FROM compilatii) AS compilatii,
    (SELECT COUNT(*) FROM album a WHERE NOT EXISTS (SELECT 1 FROM album_piese ap WHERE ap.album_id = a.id))
        + (SELECT COUNT(*) FROM compilatii c WHERE NOT EXISTS (SELECT 1 FROM compilatii_piese cp WHERE cp.compilatie_id = c.id)) AS fara_piese