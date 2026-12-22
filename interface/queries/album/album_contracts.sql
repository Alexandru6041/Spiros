SELECT c.id, c.numar, c.tip, c.valoare, c.moneda, c.referinta_factura
FROM contracte_albume ca
JOIN contracte c ON c.id = ca.contract_id
WHERE ca.album_id = $1
ORDER BY c.data_semnare DESC NULLS LAST