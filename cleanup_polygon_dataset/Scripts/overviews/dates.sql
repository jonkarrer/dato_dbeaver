UPDATE overviews
SET list_date=NULL 
WHERE list_date='';


ALTER TABLE overviews
ALTER COLUMN list_date SET DATA TYPE DATE
USING CAST(list_date AS DATE);