SELECT pp.id AS pp_id, pa.id AS parti_id, pa.nume, pp.alias_id, a.alias
FROM Piese_Persoane pp
JOIN Parti pa ON pa.id = pp.parti_id
LEFT JOIN Aliasuri a ON a.id = pp.alias_id
WHERE pp.piesa_id = $1
ORDER BY pa.nume;