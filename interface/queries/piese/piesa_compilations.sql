SELECT DISTINCT co.id, co.nume
FROM (
    SELECT c.id, c.nume
    FROM Compilatii_Piese cpi
    JOIN Compilatii c ON c.id = cpi.compilatie_id
    WHERE cpi.piesa_id = $1
    UNION
    SELECT co.id, co.nume
    FROM Contracte_Piese ctp
    JOIN Contracte k ON k.id = ctp.contract_id AND k.tip = 'intern'
    JOIN Contracte_Compilatii cc ON cc.contract_id = k.id
    JOIN Compilatii co ON co.id = cc.compilatie_id
    WHERE ctp.piesa_id = $1
) co
ORDER BY co.nume;