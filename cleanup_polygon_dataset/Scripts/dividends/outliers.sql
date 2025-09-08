SUMMARIZE dividends;

SELECT * FROM polygon_clean.main.dividends ORDER BY cash_amount DESC;

SELECT * FROM polygon_clean.main.dividends WHERE ticker='EZEN' ORDER BY cash_amount DESC;

SELECT mode(cash_amount) FROM polygon_clean.main.dividends WHERE ticker='TKURF';

UPDATE polygon_clean.main.dividends
SET cash_amount=3750.0000
WHERE id='E3a6cdbed302036ac783fd947bf4550773821731aee9d5efc150d483a6b063732';

