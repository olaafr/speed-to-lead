SELECT
  lead_id,
  created_date,
  source,
  owner,
  minutes_to_first_touch,
  minutes_to_first_touch <= 60 AS within_sla,
  CASE
    WHEN minutes_to_first_touch IS NULL THEN '4. No touch'
    WHEN minutes_to_first_touch <= 60 THEN '1. < 1 hour'
    WHEN minutes_to_first_touch <= 1440 THEN '2. 1–24 hours'
    ELSE '3. > 24 hours'
  END AS response_bucket,
  IF(DATE(created_date) < DATE '2026-07-01', 'Before', 'After') AS period
FROM `speed-to-lead-516013.keystone.leads`;