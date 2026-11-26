SELECT
    event_id,
    COUNT(*) AS product_records
FROM main.recalls
WHERE classification = 'Class I'
  AND recalling_firm = 'Customed, Inc'
GROUP BY event_id
ORDER BY product_records DESC;