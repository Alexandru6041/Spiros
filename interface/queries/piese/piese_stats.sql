WITH majore AS (
    SELECT id FROM Platforme WHERE majora
),
ext AS (
    SELECT DISTINCT cp.piesa_id
    FROM Contracte_Piese cp
    JOIN Contracte c ON c.id = cp.contract_id
    WHERE c.tip = 'extern' AND (c.valoare > 0 OR c.referinta_factura IS NOT NULL)
)
SELECT
    (SELECT COUNT(*) FROM Piese) AS total,
    (SELECT COUNT(*) FROM Piese p
     WHERE NOT EXISTS (
        SELECT 1 FROM majore m
        WHERE NOT EXISTS (
            SELECT 1 FROM Distribuire d
            WHERE d.piesa_id = p.id AND d.platforma_id = m.id AND d.status = 'public' AND d.modalitate = 'individual'))) AS complet,
    (SELECT COUNT(*) FROM Piese p
     WHERE EXISTS (
        SELECT 1 FROM majore m
        WHERE NOT EXISTS (
            SELECT 1 FROM Distribuire d
            WHERE d.piesa_id = p.id AND d.platforma_id = m.id AND d.status IN ('public', 'private') AND d.modalitate = 'individual'))) AS lipsa,
    (SELECT COUNT(*) FROM Piese p
     WHERE NOT EXISTS (SELECT 1 FROM ext e WHERE e.piesa_id = p.id)) AS fara_contract;