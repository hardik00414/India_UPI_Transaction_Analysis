SELECT quarter_start,
       ROUND(transaction_volume_million/1000.0, 2) AS transactions_billion,
       ROUND(transaction_value_inr_billion/1000.0, 2) AS value_inr_trillion
FROM upi_quarters
ORDER BY quarter_start;
