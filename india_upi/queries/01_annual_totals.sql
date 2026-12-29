SELECT fy_start,
       ROUND(SUM(transaction_volume_million)/1000.0, 2) AS transactions_billion,
       ROUND(SUM(transaction_value_inr_billion)/1000.0, 2) AS value_inr_trillion
FROM upi_quarters
GROUP BY fy_start
ORDER BY fy_start;
