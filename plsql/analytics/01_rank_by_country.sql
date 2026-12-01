-- Business Q: Which product is most scanned in each country?
SELECT product_barcode, scan_country, bottle_count,
  RANK() OVER (PARTITION BY scan_country ORDER BY bottle_count DESC) AS rank_in_country
FROM SCAN;
