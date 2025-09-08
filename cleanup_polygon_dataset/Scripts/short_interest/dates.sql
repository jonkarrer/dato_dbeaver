select * from polygon_clean.main.short_interest WHERE settlement_date='';

ALTER TABLE polygon_clean.main.short_interest
ALTER COLUMN settlement_date SET DATA TYPE DATE
USING CAST(settlement_date AS DATE);