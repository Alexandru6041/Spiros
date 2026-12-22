SELECT c.id, c.numar, c.tip, c.valoare, c.moneda, c.referinta_factura
FROM contracte_compilatii cc
JOIN contracte c ON c.id = cc.contract_id
WHERE cc.compilatie_id = $1
ORDER BY c.data_semnare DESC NULLS LAST