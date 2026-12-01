# UPI Payment Success Rate & Failure Analysis

**Portfolio project | MySQL 8.0 | Power BI | Synthetic fintech payments data**

## Overview
An end-to-end business analytics case study investigating payment-intent success, failed attempts, bank and merchant performance, retry recovery and processing latency.

> **Data disclaimer:** All data is synthetic. This is an independent portfolio project and is not affiliated with, commissioned by, or based on internal PhonePe or NPCI data. Bank/merchant labels and response codes are illustrative.

## Business problem
A fictional digital payments platform wants to understand where unsuccessful payment intents are concentrated and what should be investigated to improve payment reliability.

## Dataset
- 20,000 unique payment intents
- 8 synthetic bank labels
- 80 synthetic merchants
- 3 platforms
- Attempt-level response and latency records
- Date range: 1–30 October 2025

See [`docs/data_dictionary.md`](docs/data_dictionary.md), [`docs/kpi_definitions.md`](docs/kpi_definitions.md) and [`docs/business_problem.md`](docs/business_problem.md).

## Repository structure
```text
phonepe-ba-project01/
├── data/
│   ├── banks.csv
│   ├── merchants.csv
│   ├── platforms.csv
│   ├── transactions.csv
│   └── payment_attempts.csv
├── sql/
│   ├── 01_schema.sql
│   └── 02_analysis_queries.sql
├── docs/
│   ├── business_problem.md
│   ├── data_dictionary.md
│   └── kpi_definitions.md
├── powerbi/
│   └── (add your .pbix file and dashboard screenshots)
└── README.md
```

## MySQL setup
1. Install/use MySQL 8.0+ and open MySQL Workbench.
2. Run `sql/01_schema.sql` to create the database and tables.
3. Import CSVs using **Table Data Import Wizard** in this order:
   - `banks.csv`
   - `merchants.csv`
   - `platforms.csv`
   - `transactions.csv`
   - `payment_attempts.csv`
4. Run `sql/02_analysis_queries.sql` query by query.

If using `LOAD DATA LOCAL INFILE`, enable local data loading in your MySQL client and configure the correct local file paths. Do not run bulk imports before creating the tables.

## Suggested dashboard pages
1. **Executive Overview:** transaction volume, success rate, failure rate, successful value, daily trend.
2. **Performance Breakdown:** bank, merchant category, region and platform.
3. **Failure Diagnostics:** response code mix, hourly failure pattern, retry recovery.
4. **Latency Analysis:** average and P95 latency by bank, platform and hour.

## Analytical discipline
- Distinguish unique payment intents from individual attempts.
- State the denominator for every rate.
- Display sample sizes with segment-level rates.
- Treat associations as investigative leads, not causal proof.
- Separate attempted transaction value from successful transaction value.

## Current status
- [x] Business problem and scope defined
- [x] Synthetic dataset generated
- [x] Data dictionary documented
- [x] KPI definitions documented
- [x] MySQL schema prepared
- [x] Starter SQL analysis queries prepared
- [ ] Validate imported data and run analysis
- [ ] Build Power BI dashboard
- [ ] Write evidence-backed findings and recommendations
- [ ] Prepare final case-study presentation

## Author
Add your name, LinkedIn and contact details before publishing.
