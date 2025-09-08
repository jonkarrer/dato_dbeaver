CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
create schema if not exists stock;
create schema if not exists otc;
create schema if not exists forex;
create schema if not exists crypto;
create schema if not exists indices;
create schema if not exists commodity;
create schema if not exists analytic;
create schema if not exists lookup;
create schema if not exists economic;
create schema if not exists financial;

-- Attach duckdb to this db
--attach 'dbname=dato user=admin host=127.0.0.1 port=5321 password=' AS dato(TYPE postgres);