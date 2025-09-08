select * from short_volume where date='';

ALTER TABLE short_volume
ALTER COLUMN date SET DATA TYPE DATE
USING CAST(date AS DATE);