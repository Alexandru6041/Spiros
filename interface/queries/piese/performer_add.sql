INSERT INTO Piese_Persoane (piesa_id, parti_id, alias_id)
VALUES ($1, $2, NULLIF($3, '')::int);