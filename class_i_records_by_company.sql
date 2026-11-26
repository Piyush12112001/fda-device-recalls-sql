SELECT
    recalling_firm,
    COUNT(*) AS class_i_records,
    COUNT(DISTINCT event_id) AS class_i_events
FROM main.recalls
WHERE classification = 'Class I'
GROUP BY recalling_firm
ORDER BY class_i_records DESC
LIMIT 10;