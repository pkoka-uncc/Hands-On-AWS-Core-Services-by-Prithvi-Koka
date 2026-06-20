SELECT DATE_FORMAT(DATE_PARSE(date, '%m-%d-%y'), '%Y-%m') AS month,
       COUNT(*) AS total_orders,
       SUM(amount) AS total_revenue
FROM itcs6190_raw_data_pk
WHERE LOWER(status) NOT IN ('cancelled', 'pending')
GROUP BY DATE_FORMAT(DATE_PARSE(date, '%m-%d-%y'), '%Y-%m')
ORDER BY month ASC
LIMIT 10;