SELECT
    channel,
    sub_channel,
    COUNT(DISTINCT customer_name) AS customers,
    SUM(quantity) AS total_units,
    SUM(sales_amount) AS total_sales
FROM customer_cohort_analysis
GROUP BY channel, sub_channel
ORDER BY total_sales DESC;