SELECT category,
       COUNT(*) AS total_orders
FROM itcs6190_raw_data_pk
GROUP BY category
ORDER BY total_orders DESC
LIMIT 10;
