# Speed-to-Lead & Revenue Reconciliation

Analysis and dashboards showing how fast a B2B sales team responds to new leads, whether a lead-routing change helped, how response speed affects revenue, and where CRM revenue and Finance's invoices disagree. **Synthetic data, portfolio project.**

**Links:** [Live dashboard](https://datastudio.google.com/s/iNerAAYtZGA) · [Case study (PDF)](link) · [Video walkthrough](link)

![Response Time & SLA dashboard](screenshots/looker-response-time-sla.png)

## Business questions
1. Did the routing change make responses faster?
2. Does responding faster win more deals?
3. Which reps need attention?
4. Where do CRM revenue and Finance's invoices disagree?

## Architecture
BigQuery (raw tables) → SQL views → Data Studio + HubSpot

## SQL models
| File | What it does |
|---|---|
| `sql/v_lead_metrics.sql` | One row per lead: minutes to first touch, SLA flag, response bucket, before/after period |
| `sql/v_lead_funnel.sql` | Leads, deals, wins and conversion rates by response-time bucket |
| `sql/v_reconciliation.sql` | CRM won deals vs. invoices: missing invoices, amount mismatches, invoices with no deal |
| `sql/checks.sql` | Validation queries (median and SLA before/after the routing change) |

## Metric definitions
- **First touch:** first logged call, email or meeting; the clock starts when the lead is created
- **SLA:** first touch within 60 minutes; untouched leads count as missed
- **Median** response time (not average), so a few very slow leads don't distort it
- **Deal win rate** = won ÷ (won + lost); **Lead → won** = won ÷ all leads

## Key results
- Median response time dropped from **111 to 51 minutes** after the routing change; SLA compliance rose from **26% to 54%**
- Leads contacted within an hour became customers **10%** of the time, vs. **4%** within a day
- One rep's median response was about **3×** the rest of the team
- **14** CRM–Finance mismatches found

## Tools
BigQuery (SQL) · Data Studio · HubSpot
