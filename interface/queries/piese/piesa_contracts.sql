SELECT c.id, c.numar, c.tip, c.valoare, c.moneda, c.referinta_factura
FROM Contracte_Piese cp
JOIN Contracte c ON c.id = cp.contract_id
WHERE cp.piesa_id = $1
ORDER BY c.data_semnare DESC NULLS LAST;