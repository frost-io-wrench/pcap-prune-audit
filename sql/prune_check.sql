WITH raw_rows AS (
  SELECT partition_key, packet_count FROM pcap_stage
),
summary AS (
  SELECT partition_key, SUM(packet_count) AS total
  FROM raw_rows GROUP BY partition_key
)
SELECT partition_key || ':' || total AS status FROM summary
UNION ALL
SELECT 'empty:0' WHERE NOT EXISTS (SELECT 1 FROM summary);