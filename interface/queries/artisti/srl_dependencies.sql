SELECT
    (SELECT COUNT(*) FROM Reprezentanti WHERE firma_id = $1) AS nr_reprezentanti,
    (SELECT COUNT(*) FROM Contracte WHERE semnatar_id = $1) AS nr_semnate,
    (SELECT COUNT(*) FROM Contracte_Persoane WHERE parti_id = $1) AS nr_contracte;