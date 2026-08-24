-- Overall KPIs
SELECT COUNT(*) total_transactions, COUNT(DISTINCT customer_id) FILTER(WHERE customer_id<>-1) unique_customers,
ROUND(SUM(amount)::numeric,2) total_transaction_value, ROUND(AVG(amount)::numeric,2) avg_transaction_value
FROM financial_transactions WHERE status='Completed';

-- Monthly trend
SELECT month, COUNT(*) transactions, ROUND(SUM(amount)::numeric,2) transaction_value
FROM financial_transactions WHERE status='Completed' GROUP BY month ORDER BY month;

-- Product performance
SELECT product_name,product_category,COUNT(*) transactions,ROUND(SUM(amount)::numeric,2) transaction_value
FROM financial_transactions WHERE status='Completed' GROUP BY product_name,product_category ORDER BY transaction_value DESC;

-- Regional performance
SELECT region,COUNT(*) transactions,ROUND(SUM(amount)::numeric,2) transaction_value
FROM financial_transactions WHERE status='Completed' GROUP BY region ORDER BY transaction_value DESC;

-- Channel performance
SELECT channel,COUNT(*) transactions,ROUND(SUM(amount)::numeric,2) transaction_value
FROM financial_transactions WHERE status='Completed' GROUP BY channel ORDER BY transaction_value DESC;

-- Transaction type mix
SELECT transaction_type,COUNT(*) transactions,ROUND(SUM(amount)::numeric,2) transaction_value
FROM financial_transactions WHERE status='Completed' GROUP BY transaction_type ORDER BY transaction_value DESC;

-- Success rate
SELECT channel,COUNT(*) total_attempts,SUM(is_successful) successful_transactions,
ROUND(100.0*SUM(is_successful)/COUNT(*),2) success_rate_pct
FROM financial_transactions GROUP BY channel ORDER BY success_rate_pct DESC;
