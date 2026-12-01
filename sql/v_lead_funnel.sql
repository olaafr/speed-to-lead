WITH lead_deals AS (
  SELECT m.lead_id, m.response_bucket, d.deal_id, d.stage
  FROM `speed-to-lead-516013.keystone.v_lead_metrics` m
  LEFT JOIN `speed-to-lead-516013.keystone.deals` d
    ON d.lead_id = m.lead_id
)
SELECT
  response_bucket,
  COUNT(DISTINCT lead_id) AS leads,
  COUNT(DISTINCT deal_id) AS deals,
  COUNTIF(stage = 'Closed won') AS won,
  COUNTIF(stage = 'Closed lost') AS lost,
  SAFE_DIVIDE(COUNT(DISTINCT deal_id), COUNT(DISTINCT lead_id)) AS lead_to_deal,
  SAFE_DIVIDE(COUNTIF(stage = 'Closed won'),
              COUNTIF(stage IN ('Closed won', 'Closed lost'))) AS deal_win_rate,
  SAFE_DIVIDE(COUNTIF(stage = 'Closed won'), COUNT(DISTINCT lead_id)) AS lead_to_won
FROM lead_deals
GROUP BY response_bucket;