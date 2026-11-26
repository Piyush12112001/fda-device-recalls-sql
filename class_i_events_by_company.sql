SELECT
    CASE
        WHEN recalling_firm = 'MEDLINE INDUSTRIES, LP - Northfield'
            THEN 'Medline Industries, LP'
        WHEN recalling_firm = 'Smiths Medical ASD, Inc.'
            THEN 'Smiths Medical ASD Inc.'
        ELSE recalling_firm
    END AS company,
    COUNT(DISTINCT event_id) AS class_i_events
FROM main.recalls
WHERE classification = 'Class I'
GROUP BY company
ORDER BY class_i_events DESC, company
LIMIT 10;