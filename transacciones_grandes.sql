SELECT
  block_timestamp,
  `hash`,
  size,
  ROUND(size / 1000000, 2) AS size_mb,
  input_count,
  output_count,
  output_value,
  output_value / 100000000 AS output_value_btc
FROM
  `bigquery-public-data.crypto_bitcoin.transactions`
WHERE
  block_timestamp IS NOT NULL
  AND size > 1048576
ORDER BY
  size DESC
LIMIT 20;
