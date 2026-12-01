WITH won_deals AS (
  SELECT deal_id, owner, amount_usd AS crm_amount
  FROM `speed-to-lead-516013.keystone.deals`
  WHERE stage = 'Closed won'
),
inv AS (
  SELECT invoice_id, crm_deal_id, amount_usd AS finance_amount
  FROM `speed-to-lead-516013.keystone.invoices`
)
SELECT
  CASE
    WHEN i.invoice_id IS NULL THEN 'Won deal with no invoice'
    WHEN w.deal_id IS NULL THEN 'Invoice with no CRM deal'
    ELSE 'Amount mismatch'
  END AS exception_type,
  w.deal_id,
  i.invoice_id,
  w.owner,
  w.crm_amount,
  i.finance_amount,
  w.crm_amount - i.finance_amount AS difference
FROM won_deals w
FULL OUTER JOIN inv i ON i.crm_deal_id = w.deal_id
WHERE i.invoice_id IS NULL
   OR w.deal_id IS NULL
   OR w.crm_amount != i.finance_amount;