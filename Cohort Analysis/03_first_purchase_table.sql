CREATE TABLE customer_cohort_analysis AS
SELECT
    DATE_TRUNC('month', cfp.first_purchase_date) AS cohort_month,
    p."Customer Name"  AS customer_name,
    p."Distributor"    AS distributor,
    cfp.first_purchase_date,

    TO_DATE(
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
    ) AS purchase_date,

    (
        (DATE_PART('year', age(
            TO_DATE(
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
            ),
            cfp.first_purchase_date
        )) * 12
        +
        DATE_PART('month', age(
            TO_DATE(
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
            ),
            cfp.first_purchase_date
        ))
    )::INT AS period_number,

    p."Sales"::NUMERIC     AS sales_amount,
    p."Quantity"::INT     AS quantity,
    p."Product Name"      AS product_name,
    p."Channel"           AS channel,
    p."Sub-channel"       AS sub_channel,
    p."Product Class"     AS product_class,
    p."City"              AS city,
    p."Country"           AS country

FROM pharma_sales_staging p
JOIN customer_first_purchase cfp
  ON p."Customer Name" = cfp.customer_name
 AND p."Distributor"  = cfp.distributor;