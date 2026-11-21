SELECT
    p.id,
    p.nume,
    r.functie,
    CASE
        WHEN EXISTS (SELECT 1 FROM Piese_Persoane pp WHERE pp.parti_id = p.id) THEN 'Artist'
        WHEN p.tip = 'srl' THEN 'SRL'
        ELSE 'Colaborator'
    END AS tip_afisat
FROM Reprezentanti r
JOIN Parti p ON p.id = r.reprezentant_id
WHERE r.firma_id = $1
ORDER BY p.nume;