SELECT p.id, p.nume
FROM Parti p
WHERE p.tip = 'persoana'
  AND p.activ = true
  AND p.id NOT IN (
      SELECT reprezentant_id FROM Reprezentanti WHERE firma_id = $1
  )
ORDER BY p.nume;