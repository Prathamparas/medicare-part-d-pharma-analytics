CREATE TABLE customer_first_purchase (
    customer_name TEXT,
    distributor TEXT,
    first_purchase_date DATE
);

INSERT INTO customer_first_purchase
SELECT
    p."Customer Name" AS customer_name,
    p."Distributor"   AS distributor,
    MIN(
        to_date(
            p."Year" || '-' ||
            CASE p."Month"
                WHEN 'January'   THEN '01'
                WHEN 'February'  THEN '02'
                WHEN 'March'     THEN '03'
                WHEN 'April'     THEN '04'
                WHEN 'May'       THEN '05'
                WHEN 'June'      THEN '06'
                WHEN 'July'      THEN '07'
                WHEN 'August'    THEN '08'
                WHEN 'September' THEN '09'
                WHEN 'October'   THEN '10'
                WHEN 'November'  THEN '11'
                WHEN 'December'  THEN '12'
            END || '-01',
            'YYYY-MM-DD'
        )
    ) AS first_purchase_date
FROM pharma_sales_staging p
WHERE p."Customer Name" IS NOT NULL
  AND p."Customer Name" <> ''
GROUP BY
    p."Customer Name",
    p."Distributor";

