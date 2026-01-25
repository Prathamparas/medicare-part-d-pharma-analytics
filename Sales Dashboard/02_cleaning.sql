
UPDATE pharma_sales_staging

SET country = UPPER(country),
    product_class = UPPER(product_class),
    channel = UPPER(channel);

SELECT * FROM pharma_sales_staging WHERE "sales"::NUMERIC < 0;

DELETE FROM pharma_sales_staging WHERE "Quantity"::NUMERIC <= 0;

DROP TABLE IF EXISTS pharma_sales_staging;
CREATE TABLE pharma_sales_main as SELECT 
    "Customer Name",
    "City",
    "Country",
    "Channel",
    "Product Name",
    "Product Class",
    "Quantity",
    "Price",
    "Sales",
  TO_DATE(CONCAT("Month", ' ', "Year"), 'Month YYYY') 
as transaction_date,"Manager" as Manager,"Sales Team" as "Sales Team"
FROM pharma_sales_staging;



