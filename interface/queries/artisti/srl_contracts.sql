SELECT DISTINCT
    c.id,
    c.numar,
    c.valoare,
    c.moneda,
    c.referinta_factura,
    c.data_semnare,
    s.nume AS semnatar_nume
FROM Contracte c
JOIN Parti s ON s.id = c.semnatar_id
LEFT JOIN Contracte_Persoane cp ON cp.contract_id = c.id
WHERE c.semnatar_id = $1 OR cp.parti_id = $1
ORDER BY c.data_semnare DESC NULLS LAST;