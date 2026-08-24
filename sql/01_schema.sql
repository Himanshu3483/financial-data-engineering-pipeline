DROP TABLE IF EXISTS financial_transactions;
CREATE TABLE financial_transactions (
transaction_id BIGINT PRIMARY KEY, transaction_date DATE NOT NULL, customer_id BIGINT NOT NULL,
product_id BIGINT NOT NULL, transaction_type VARCHAR(30) NOT NULL, amount NUMERIC(14,2) NOT NULL,
units NUMERIC(14,3) NOT NULL CHECK(units>0), channel VARCHAR(50) NOT NULL, region VARCHAR(30) NOT NULL,
payment_method VARCHAR(50) NOT NULL, status VARCHAR(30) NOT NULL, product_name VARCHAR(100) NOT NULL,
product_category VARCHAR(50) NOT NULL, net_amount NUMERIC(14,2) NOT NULL, month VARCHAR(7) NOT NULL,
year INTEGER NOT NULL, month_num INTEGER NOT NULL, is_successful INTEGER NOT NULL);
