-- Country
drop table if exists dato.lookup.country;
create table lookup.country (
	code text primary key
);
--insert into dato.lookup.country (code) select country from countries;

-- Currency
drop table if exists dato.lookup.currency;
create table dato.lookup.currency(
	code text primary key,
	name text not null
);
--insert into dato.lookup.currency (code, name) select distinct fromCurrency, fromName from forex_pairs;

-- Market
drop table if exists dato.lookup.market;
create table dato.lookup.market(
	code text primary key,
	name text not null
);
insert into dato.lookup.market (code, name) values
('OTC', 'Over The Counter'),
('CRYPTO', 'Crypto Currencies'),
('STOCKS', 'Stock Market'),
('FX', 'Foreign Exchange'),
('COM', 'Commodities'),
('INDEX', 'Indicies');

-- Sector
drop table if exists dato.lookup.sector;
create table dato.lookup.sector(
	code char(3) primary key,
	name text not null
);
insert into dato.lookup.sector (code, name) values
('BMA', 'Basic Materials'),
('COM','Communication Services'),
('CCY', 'Consumer Cyclical'),
('CDE', 'Consumer Defensive'),
('ENG', 'Energy'),
('FIN', 'Financial Services'),
('HEA', 'Healthcare'),
('IND', 'Industrials'),
('RET', 'Real Estate'),
('TEC', 'Technology'),
('UTI', 'Utilities');

-- Industry
drop table if exists dato.lookup.industry;
create table dato.lookup.industry(
	id serial primary key,
	name text not null
);
--insert into dato.lookup.industry (name) select industry from industries;

-- Company
drop table if exists dato.lookup.company;
create table dato.lookup.company (
	id serial primary key,
	name text not null,
	market_cap real,
	list_date DATE,
	ticker text not null,
	address_state char(2),
	employees integer,
	market_code text references lookup.market(code),
	currency_code text references lookup.currency(code)
);
-- insert into dato.lookup.company (name, market_cap, list_date, address_state, market_code, currency_code, ticker, employees) select name, market_cap, list_date, address_state, UPPER( market), UPPER(currency_name), ticker_root, total_employees from overviews;

-- Events
drop table if exists dato.lookup.event;
create table dato.lookup.event (
	company_id integer references dato.lookup.company(id),
	start_symbol text not null,
	end_symbol text not null,
	composite_figi char(12),
	cik char(10),
	date date not null,
	type text not null
);
--insert into dato.lookup.event (company_id, start_symbol, end_symbol, composite_figi, cik, date, type)
--select com.id, ev.ticker, ev.new_ticker, ev.composite_figi, ev.cik, ev.event_date, ev.event_type
--from events ev
--inner join dato.lookup.company com on ev.ticker = com.ticker;

-- Splits
drop table if exists dato.lookup.split;
create table dato.lookup.split (
	company_id integer references dato.lookup.company(id),
	date date not null,
	split_from real not null,
	split_to real not null
);
--insert into dato.lookup.split (company_id, date, split_from, split_to)
--select com.id, sp.execution_date, sp.split_from, sp.split_to
--from splits sp
--inner join dato.lookup.company com on sp.ticker = com.ticker;