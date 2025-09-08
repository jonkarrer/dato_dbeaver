UPDATE polygon_clean.main.dividends
SET pay_date=NULL
WHERE pay_date='';

UPDATE polygon_clean.main.dividends
SET record_date=NULL
WHERE record_date='';

UPDATE polygon_clean.main.dividends
SET declaration_date=NULL
WHERE declaration_date='';

ALTER TABLE polygon_clean.main.dividends
ALTER COLUMN ex_dividend_date SET DATA TYPE DATE
USING CAST(ex_dividend_date AS DATE);

ALTER TABLE polygon_clean.main.dividends
ALTER COLUMN pay_date SET DATA TYPE DATE
USING CAST(pay_date AS DATE);

ALTER TABLE polygon_clean.main.dividends
ALTER COLUMN record_date SET DATA TYPE DATE
USING CAST(record_date AS DATE);

ALTER TABLE polygon_clean.main.dividends
ALTER COLUMN declaration_date SET DATA TYPE DATE
USING CAST(declaration_date AS DATE);