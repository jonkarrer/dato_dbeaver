select * from inflation where date='';

ALTER TABLE inflation
ALTER COLUMN date SET DATA TYPE DATE
USING CAST(date AS DATE);