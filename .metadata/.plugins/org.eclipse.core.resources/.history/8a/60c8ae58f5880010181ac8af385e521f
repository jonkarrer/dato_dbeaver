drop table if exists dato.financial.filing;
create table dato.financial.filing (
	id uuid primary key default uuid_generate_v4(),
	company_id integer references dato.lookup.company(id),
	filing_ticker text not null,
	fiscal_year char(4) not null,
	fiscal_period text not null,
	timeframe text not null,
	start_date date not null,
	end_date date not null,
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert into dato.financial.filing (id, company_id, filing_ticker, fiscal_year, fiscal_period, timeframe, start_date, end_date) select distinct on (ff.id) ff.id, com.id, tik.ticker, ff.fiscal_year, ff.fiscal_period, ff.timeframe, ff.real_start_date, ff.real_end_date
--from financial_filings ff
--inner join filing_tickers tik on ff.id = tik.filing_id
--inner join dato.lookup.company com on tik.ticker = com.ticker;

drop table if exists dato.financial.comprehensive_income_items;
create table dato.financial.comprehensive_income_items (
	filing_id uuid references dato.financial.filing(id),
	line_item_key text not null,
	value real not null,
	currency_code char(3) references dato.lookup.currency(code),
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert into dato.financial.comprehensive_income_items (filing_id, line_item_key, value, currency_code) select ci.filing_id, ci.line_item_key, ci.value, ci.unit from comprehensive_income_items ci 
--inner join dato.financial.filing fi on fi.id = ci.filing_id;

drop table if exists dato.financial.income_statement_items;
create table dato.financial.income_statement_items (
	filing_id uuid references dato.financial.filing(id),
	line_item_key text not null,
	value real not null,
	unit text not null,
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert into dato.financial.income_statement_items (filing_id, line_item_key, value, unit) select ci.filing_id, ci.line_item_key, ci.value, ci.unit from income_statement_items ci 
--inner join dato.financial.filing fi on fi.id = ci.filing_id;

drop table if exists dato.financial.cash_flow_items;
create table dato.financial.cash_flow_items (
	filing_id uuid references dato.financial.filing(id),
	line_item_key varchar(100) not null,
	value real not null,
	unit text not null,
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert insert into dato.financial.cash_flow_items (filing_id, line_item_key, value, unit) select ci.filing_id, ci.line_item_key, ci.value, ci.unit from cash_flow_items ci 
--inner join dato.financial.filing fi on fi.id = ci.filing_id;

drop table if exists dato.financial.balance_sheet_items;
create table dato.financial.balance_sheet_items (
	filing_id uuid references dato.financial.filing(id),
	line_item_key varchar(100) not null,
	value real not null,
	unit text not null,
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert into dato.financial.balance_sheet_items (filing_id, line_item_key, value, unit) select ci.filing_id, ci.line_item_key, ci.value, ci.unit from balance_sheet_items ci 
--inner join dato.financial.filing fi on fi.id = ci.filing_id;

drop table if exists dato.financial.dividend;
create table dato.financial.dividend (
	company_id integer references lookup.company(id),
	cash_amount real not null,
	declare_date date,
	ex_dividend_date date,
	pay_date date,
	record_date date,
	type text,
	frequency int,
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert into postgres_db.financial.dividend (company_id, cash_amount, declare_date, ex_dividend_date, pay_date, record_date, type, frequency)
--select com.id, div.cash_amount, div.declaration_date, div.ex_dividend_date, div.pay_date, div.record_date, div.dividend_type, div.frequency
--from dividends div
--inner join postgres_db.lookup.company com on div.ticker = com.ticker;

drop table if exists dato.financial.short_interest;
create table dato.financial.short_interest (
	company_id integer references dato.lookup.company(id),
	settlement_date date not null,
	value bigint not null,
	avg_daily_volume bigint not null,
	days_to_cover decimal(10,2),
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert into postgres_db.financial.short_interest (company_id, settlement_date, value, avg_daily_volume, days_to_cover)
--select com.id, si.settlement_date, si.short_interest, si.avg_daily_volume, si.days_to_cover
--from short_interest si
--inner join postgres_db.lookup.company com on si.ticker = com.ticker;

drop table if exists dato.financial.short_volume;
create table dato.financial.short_volume (
	company_id integer references dato.lookup.company(id),
	total_volume bigint not null,
	short_volume bigint not null,
	exempt_volume bigint not null,
	non_exempt_volume bigint not null,
	short_volume_ratio decimal(10,2) not null,
	created_at timestamp default CURRENT_TIMESTAMP
);
--insert into postgres_db.financial.short_volume (company_id, total_volume, short_volume, exempt_volume, non_exempt_volume, short_volume_ratio)
--select com.id, sv.total_volume, sv.short_volume, sv.exempt_volume, sv.non_exempt_volume, sv.short_volume_ratio
--from short_volume sv
--inner join postgres_db.lookup.company com on sv.ticker = com.ticker;