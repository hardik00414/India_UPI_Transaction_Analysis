SELECT fy_start,
       ROUND(1000.0 * SUM(transaction_value_inr_billion)
             / SUM(transaction_volume_million), 2) AS average_payment_inr
FROM upi_quarters
GROUP BY fy_start
ORDER BY fy_start;
