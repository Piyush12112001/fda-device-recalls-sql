# FDA Medical Device Recalls in SQLite

In my Excel project, the company with the most Class I recall records was different from the company with the most recall events. I wanted to see if I could reproduce that result in SQL. I also checked how the number of Class I events changed over time.

## Data and method

I used 40,481 product records from the openFDA device enforcement dataset. One recall event can cover multiple products, so I counted rows for product records and used `COUNT(DISTINCT event_id)` for recall events.

For the event ranking, I grouped the two Medline Industries LP labels together and standardized the comma variant of Smiths Medical ASD Inc. For the yearly counts, I used the year in `report_date`.

## What I found

- **Baxter led with 30 distinct Class I recall events**, followed by Medline with 27 and Smiths Medical ASD with 25.
- **Customed led with 412 Class I product records across two events.** One event accounted for 233 records and the other for 179.
- **Class I recall events rose each year from 2022 through 2025**, from 66 to 80 to 114 to 135. The 87 events in 2026 cover a partial year. The dataset also covers only part of 2012.

## How to run the queries

1. Create a database in DB Browser for SQLite.
2. Go to **File → Import → Table from CSV file** and select `fda_device_recalls_trimmed.csv`.
3. Name the table `recalls`, check **Column names in first line**, and leave the field separator set to comma.
4. Click **OK** to import the data, then click **Write Changes**. The table should contain 40,481 rows.
5. Open **Execute SQL**, use the yellow folder icon to open one of the queries below, and click the blue **▶** button.

| SQL file | What it shows |
| --- | --- |
| `class_i_events_by_company.sql` | Company ranking by distinct Class I events |
| `class_i_records_by_company.sql` | Company ranking by Class I product records |
| `class_i_events_by_year.sql` | Distinct Class I events by FDA report year |
| `customed_class_i_events.sql` | Product-record counts for Customed’s two Class I events |

[See my original Excel project](https://github.com/Piyush12112001/fda-device-recalls-excel)
