SELECT
    cohort_month,
    period_number,
    COUNT(DISTINCT customer_name) AS active_customers,
    FIRST_VALUE(COUNT(DISTINCT customer_name))
        OVER (PARTITION BY cohort_month ORDER BY period_number)
        AS cohort_size,
    ROUND(
        COUNT(DISTINCT customer_name) * 100.0 /
        FIRST_VALUE(COUNT(DISTINCT customer_name))
            OVER (PARTITION BY cohort_month ORDER BY period_number),
        2
    ) AS retention_percentage
FROM customer_cohort_analysis
GROUP BY cohort_month, period_number
ORDER BY cohort_month, period_number;