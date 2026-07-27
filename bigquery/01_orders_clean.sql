CREATE OR REPLACE TABLE `crm-profolio.online_retail.orders_clean` AS

SELECT
  Invoice,
  StockCode,
  Description,
  Quantity,
  InvoiceDate,
  Price,
  CAST(`Customer ID` AS INT64)   AS CustomerID,
  Country,
  ROUND(Quantity * Price, 2)     AS Revenue,
  FORMAT_TIMESTAMP('%Y-%m', InvoiceDate)                                 AS year_month,
  CONCAT(
    CAST(EXTRACT(YEAR FROM InvoiceDate) AS STRING),
    ' Q',
    CAST(CEILING(EXTRACT(MONTH FROM InvoiceDate) / 3.0) AS STRING)
  )                                                                       AS year_quarter
FROM `crm-profolio.online_retail.online_retail`
WHERE
  REGEXP_CONTAINS(Invoice, r'^\d{6}$')
  AND REGEXP_CONTAINS(StockCode, r'^\d{5}$|^\d{5}[A-Za-z]+$|^DCGS')
  AND Quantity > 0
  AND Price > 0
  AND `Customer ID` IS NOT NULL;