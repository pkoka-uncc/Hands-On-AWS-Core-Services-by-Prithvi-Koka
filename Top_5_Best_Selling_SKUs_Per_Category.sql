WITH ranked AS (
    SELECT category,
           sku,
           SUM(amount) AS total_revenue,
           SUM(qty) AS total_units_sold,
           RANK() OVER (PARTITION BY category ORDER BY SUM(amount) DESC) AS rnk
    FROM itcs6190_raw_data_pk
    WHERE LOWER(status) NOT IN ('cancelled', 'pending')
      AND qty > 0
    GROUP BY category, sku
)
SELECT category, sku, total_revenue, total_units_sold, rnk
FROM ranked
WHERE rnk <= 5
ORDER BY category, rnk
LIMIT 10;
