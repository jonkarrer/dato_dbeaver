-- Exchange
drop table if exists dato.stock.exchange;
CREATE TABLE stock.exchange (
    id SERIAL PRIMARY KEY,
    country_code text references dato.lookup.country(code),
    currency_code text references dato.lookup.currency(code),
    exchange_name text NOT NULL,
    acronym text,
    operating_mic text,
    segment_mic text NOT NULL,
    delay_minutes int DEFAULT 0
);

-- Insert statements for all stock exchanges
INSERT INTO dato.stock.exchange (country_code, exchange_name, acronym, operating_mic, segment_mic, currency_code, delay_minutes) VALUES
-- North America
('US', 'New York Stock Exchange', 'NYSE', 'XNYS', 'XNYS', 'USD', 0),
('US', 'NASDAQ', 'NASDAQ', 'XNAS', 'XNAS', 'USD', 0),
('US', 'CBOE BZX Exchange', 'BZX', 'XCBO', 'BATS', 'USD', 0),
('US', 'NYSE American', 'NYSEAM', 'XASE', 'XASE', 'USD', 15),
('US', 'IEX Exchange', 'IEX', 'IEXG', 'IEXG', 'USD', 0),
('US', 'NYSE Arca', 'ARCA', 'ARCX', 'ARCX', 'USD', 0),
('US', 'CBOE EDGX', 'EDGX', 'XCBO', 'EDGX', 'USD', 0),
('US', 'CBOE EDGA', 'EDGA', 'XCBO', 'EDGA', 'USD', 0),
('US', 'NYSE National', NULL, 'XCIS', 'XCIS', 'USD', 15),
('US', 'MEMX', 'MEMX', 'MEMX', 'MEMX', 'USD', 0),
('US', 'LTSE', 'LTSE', 'LTSE', 'LTSE', 'USD', 15),
('US', 'MIAX PEARL', 'PEARL', 'EPRL', 'EPRL', 'USD', 15),
('US', 'Chicago Stock Exchange', 'CHX', 'XCHI', 'XCHI', 'USD', 15),
('US', 'NYSE Chicago', NULL, 'XCHI', 'XCHI', 'USD', 15),
('US', 'NASDAQ BX', 'BX', 'XBOS', 'XBOS', 'USD', 0),
('US', 'NASDAQ PHLX', 'PHLX', 'XPHL', 'XPHL', 'USD', 15),
('CA', 'Toronto Stock Exchange', 'TSX', 'XTSE', 'XTSE', 'CAD', 15),
('CA', 'TSX Venture Exchange', 'TSXV', 'XTSX', 'XTSX', 'CAD', 15),
('MX', 'Mexican Stock Exchange', 'BMV', 'XMEX', 'XMEX', 'MXN', 20),
('EU', 'Euronext Amsterdam', NULL, 'XAMS', 'XAMS', 'EUR', 15),
('EU', 'Euronext Paris', NULL, 'XPAR', 'XPAR', 'EUR', 15),
('EU', 'Euronext Brussels', NULL, 'XBRU', 'XBRU', 'EUR', 15),
('EU', 'Euronext Lisbon', NULL, 'XLIS', 'XLIS', 'EUR', 15),
('EU', 'Euronext Dublin', NULL, 'XDUB', 'XDUB', 'EUR', 15),
('GB', 'London Stock Exchange', 'LSE', 'XLON', 'XLON', 'GBP', 15),
('GB', 'LSE AIM', 'AIM', 'XLON', 'XAIM', 'GBP', 15),
('DE', 'Frankfurt Stock Exchange', 'FWB', 'XFRA', 'XFRA', 'EUR', 15),
('DE', 'XETRA', 'XETRA', 'XETR', 'XETR', 'EUR', 15),
('CH', 'SIX Swiss Exchange', 'SIX', 'XSWX', 'XSWX', 'CHF', 15),
('IT', 'Borsa Italiana', NULL, 'XMIL', 'XMIL', 'EUR', 15),
('ES', 'BME Spanish Exchanges', 'BME', 'XMAD', 'XMAD', 'EUR', 15),
('TR', 'Borsa Istanbul', 'BIST', 'XIST', 'XIST', 'TRY', 15),
('RU', 'Moscow Exchange', 'MOEX', 'XMOS', 'XMOS', 'RUB', 15),
('PL', 'Warsaw Stock Exchange', 'WSE', 'XWAR', 'XWAR', 'PLN', 15),
('SE', 'Nasdaq Stockholm', NULL, 'XSTO', 'XSTO', 'SEK', 15),
('NO', 'Oslo Børs', 'OSE', 'XOSL', 'XOSL', 'NOK', 15),
('DK', 'Nasdaq Copenhagen', NULL, 'XCSE', 'XCSE', 'DKK', 15),
('JP', 'Tokyo Stock Exchange', 'TSE', 'XTKS', 'XTKS', 'JPY', 20),
('JP', 'Osaka Exchange', 'OSE', 'XOSA', 'XOSA', 'JPY', 20),
('CN', 'Shanghai Stock Exchange', 'SSE', 'XSHG', 'XSHG', 'CNY', 15),
('CN', 'Shenzhen Stock Exchange', 'SZSE', 'XSHE', 'XSHE', 'CNY', 15),
('HK', 'Hong Kong Stock Exchange', 'HKEX', 'XHKG', 'XHKG', 'HKD', 15),
('IN', 'Bombay Stock Exchange', 'BSE', 'XBOM', 'XBOM', 'INR', 15),
('IN', 'National Stock Exchange', 'NSE', 'XNSE', 'XNSE', 'INR', 15),
('AU', 'Australian Securities Exchange', 'ASX', 'XASX', 'XASX', 'AUD', 20),
('KR', 'Korea Exchange', 'KRX', 'XKRX', 'XKRX', 'KRW', 20),
('SG', 'Singapore Exchange', 'SGX', 'XSES', 'XSES', 'SGD', 15),
('TW', 'Taiwan Stock Exchange', 'TWSE', 'XTAI', 'XTAI', 'TWD', 20),
('TH', 'Stock Exchange of Thailand', 'SET', 'XBKK', 'XBKK', 'THB', 15),
('MY', 'Bursa Malaysia', NULL, 'XKLS', 'XKLS', 'MYR', 15),
('ID', 'Indonesia Stock Exchange', 'IDX', 'XIDX', 'XIDX', 'IDR', 15),
('PH', 'Philippine Stock Exchange', 'PSE', 'XPHS', 'XPHS', 'PHP', 15),
('VN', 'Ho Chi Minh Stock Exchange', 'HOSE', 'XSTC', 'XSTC', 'VND', 15),
('BR', 'B3', 'B3', 'BVMF', 'BVMF', 'BRL', 15),
('AR', 'Buenos Aires Stock Exchange', 'BCBA', 'XBUE', 'XBUE', 'ARS', 15),
('CL', 'Santiago Stock Exchange', 'BCS', 'XSGO', 'XSGO', 'CLP', 15),
('CO', 'Colombia Stock Exchange', 'BVC', 'XBOG', 'XBOG', 'COP', 15),
('PE', 'Lima Stock Exchange', 'BVL', 'XLIM', 'XLIM', 'PEN', 15),
('ZA', 'Johannesburg Stock Exchange', 'JSE', 'XJSE', 'XJSE', 'ZAR', 15),
('EG', 'Egyptian Exchange', 'EGX', 'XCAI', 'XCAI', 'EGP', 15),
('NG', 'Nigerian Exchange', 'NGX', 'XNSA', 'XNSA', 'NGN', 15),
('KE', 'Nairobi Securities Exchange', 'NSE', 'XNAI', 'XNAI', 'KES', 15),
('MA', 'Casablanca Stock Exchange', 'CSE', 'XCAS', 'XCAS', 'MAD', 15),
('IL', 'Tel Aviv Stock Exchange', 'TASE', 'XTAE', 'XTAE', 'ILS', 15),
('SA', 'Saudi Exchange (Tadawul)', 'TADAWUL', 'XSAU', 'XSAU', 'SAR', 15),
('AE', 'Abu Dhabi Securities Exchange', 'ADX', 'XADS', 'XADS', 'AED', 15),
('AE', 'Dubai Financial Market', 'DFM', 'XDFM', 'XDFM', 'AED', 15),
('QA', 'Qatar Stock Exchange', 'QSE', 'XQAT', 'XQAT', 'QAR', 15),
('KW', 'Kuwait Stock Exchange', 'KSE', 'XKUW', 'XKUW', 'KWD', 15),
('KZ', 'Kazakhstan Stock Exchange', 'KASE', 'XKAZ', 'XKAZ', 'KZT', 15),
('KZ', 'Astana International Exchange', 'AIX', 'AIXK', 'AIXK', 'USD', 15);

-- Ticker
drop table if exists dato.stock.ticker;
create table dato.stock.ticker (
	id serial primary key,
	symbol text not null,
	name text not null,
	is_active bool default true,
	cik char(10),
	composite_figi char(12),
	exchange_id integer references stock.exchange(id),
	currency_code text references lookup.currency(code),
	company_id integer references lookup.company(id)
);
--insert into postgres_db.stock.ticker (symbol, name, is_active, cik, composite_figi, exchange_id, currency_code, company_id)
--select ts.ticker, ts.name, ts.active, ts.cik, ts.composite_figi, pse.id, currency_name, plc.id
--from tickers ts
--INNER JOIN postgres_db.stock.exchange pse ON ts.primary_exchange = pse.segment_mic
--INNER JOIN postgres_db.lookup.company plc ON ts.ticker = plc.ticker;

-- Minute Bar
drop table if exists dato.stock.minute_bar;
create table dato.stock.minute_bar (
	time timestamptz not null,
	symbol text not null,
	open NUMERIC(12,4),
    high NUMERIC(12,4),
    low NUMERIC(12,4),
    close NUMERIC(12,4),
    volume BIGINT
);

-- Hypertable
select create_hypertable('dato.stock.minute_bar', 'time');
SELECT add_dimension('dato.stock.minute_bar', 'symbol', number_partitions => 16);

-- Indexes
CREATE INDEX idx_minute_bar_symbol_time ON dato.stock.minute_bar (symbol, time DESC);
CREATE INDEX idx_minute_bar_symbol_hash ON dato.stock.minute_bar USING hash (symbol);
CREATE INDEX idx_minute_bar_time_only ON dato.stock.minute_bar (time DESC);

-- Enable compression with optimal settings
ALTER TABLE dato.stock.minute_bar SET (
    timescaledb.compress,
    timescaledb.compress_segmentby = 'symbol',
    timescaledb.compress_orderby = 'time DESC'
);

-- Compress data older than 1 year
SELECT add_compression_policy('dato.stock.minute_bar', INTERVAL '1 year');


SELECT
  time_bucket('1 day', time) AS day,
  symbol,
  FIRST(open, time) AS open,
  MAX(high) AS high,
  MIN(low) AS low,
  LAST(close, time) AS close,
  SUM(volume) AS volume
FROM dato.stock.minute_bar
where symbol='A'
GROUP BY day, symbol
ORDER BY day DESC, symbol



