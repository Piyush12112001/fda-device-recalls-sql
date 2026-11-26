SELECT
    SUBSTR(report_date, 1, 4) AS report_year,
    COUNT(DISTINCT event_id) AS class_i_events
FROM main.recalls
WHERE classification = 'Class I'
GROUP BY report_year
ORDER BY report_year;