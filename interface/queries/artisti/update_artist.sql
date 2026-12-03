UPDATE parti SET
        nume = $2,
	adresa = NULLIF($3, ''),
	observatii = NULLIF($4, '')
WHERE id = $1