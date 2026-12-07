-- Monthly revenue by region
SELECT
    region,
    DATE_TRUNC('month', order_date) AS month,
    SUM(amount)                     AS revenue
FROM sales
WHERE order_date >= '2024-01-01'
AND customer_id NOT LIKE 'TEST%'
GROUP BY 1, region
ORDER BY 1;
