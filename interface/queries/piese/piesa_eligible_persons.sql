SELECT p.id, p.nume
FROM Parti p
WHERE p.tip = 'persoana' AND p.activ = true AND p.id NOT IN (SELECT parti_id FROM Piese_Persoane WHERE piesa_id = $1)
ORDER BY p.nume;