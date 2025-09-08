SELECT * FROM polygon_clean.main.financial_filings;

SELECT * FROM polygon_clean.main.comprehensive_income_items
WHERE filing_id='d551a6ba-76ed-4d0d-850c-2b17db0c3740';

SELECT real_start_date, company_name, isi.label, isi."value", ft.ticker
FROM polygon_clean.main.financial_filings ff
INNER JOIN polygon_clean.main.income_statement_items isi ON ff.id = isi.filing_id
INNER JOIN polygon_clean.main.filing_tickers ft ON ff.id = ft.filing_id;