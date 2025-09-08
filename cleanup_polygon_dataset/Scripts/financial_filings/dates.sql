SELECT * FROM financial_filings;

ALTER TABLE polygon_clean.main.financial_filings 
ALTER COLUMN start_date SET DATA TYPE DATE
USING CAST(start_date AS DATE);

ALTER TABLE polygon_clean.main.financial_filings
ADD COLUMN real_start_date DATE;

ALTER TABLE polygon_clean.main.financial_filings
ADD COLUMN real_end_date DATE;

UPDATE polygon_clean.main.financial_filings
SET real_start_date = CAST(start_date AS DATE);

UPDATE polygon_clean.main.financial_filings
SET real_end_date = CAST(end_date AS DATE);