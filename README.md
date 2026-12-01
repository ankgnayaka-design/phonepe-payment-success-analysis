# UPI Payment Success Rate & Failure Analysis

**Portfolio project | MySQL 8.0 | Synthetic fintech payments data**

## Overview

An independent SQL business-analysis case study investigating payment success and failure, bank performance, response-code patterns, retry outcomes, hourly trends and merchant-category differences.

> **Data disclaimer:** All data is synthetic. This project is not affiliated with, commissioned by, or based on internal PhonePe or NPCI data. Bank and merchant labels and response codes are illustrative.

## Business problem

A fictional digital payments platform wants to understand where unsuccessful payment transactions are concentrated and what should be investigated to improve payment reliability.

## Dataset

- 20,000 unique payment transactions
- 21,240 payment-attempt records
- 8 synthetic bank labels
- 80 synthetic merchants
- 3 platforms
- Date range: 1–30 October 2025

## Project documentation

- [Business problem](business_problem.md)
- [Data dictionary](data_dictionary.md)
- [KPI definitions](kpi_definitions.md)
- [Dataset metadata](dataset_metadata.json)
- [Dataset quality snapshot](dataset_quality_snapshot.json)
- [Detailed analysis findings and recommendations](docs/analysis_findings.md)

## SQL files

- [MySQL schema](01_schema.sql)
- [Analysis queries](02_analysis_queries.sql)

## Data files

- [Banks](banks.csv)
- [Merchants](merchants.csv)
- [Platforms](platforms.csv)
- [Transactions](transactions.csv)
- [Payment attempts](payment_attempts.csv)

## Key findings from the synthetic analysis

- Overall transaction success rate: **94.37%**.
- Bank E had the highest bank-level failure rate: **9.13%**.
- Issuer-unavailability and timeout codes represented **59.74%** of Bank E's failed attempts.
- Bank E's 06:00 failure rate was **13.00%**, compared with **3.37%** for Bank A at the same hour.
- Bank E had the highest failure rate in seven of eight merchant categories.

See [the detailed findings](docs/analysis_findings.md) for denominators, tables, caveats and recommendations.

## MySQL setup

1. Use MySQL 8.0+ and open MySQL Workbench.
2. Run `01_schema.sql` to create the database and tables.
3. Import the CSV files using **Table Data Import Wizard** in this order:
   - `banks.csv`
   - `merchants.csv`
   - `platforms.csv`
   - `transactions.csv`
   - `payment_attempts.csv`
4. Run `02_analysis_queries.sql` query by query.

If using `LOAD DATA LOCAL INFILE`, enable local data loading in your MySQL client and configure the correct local file paths. Create the tables before importing data.

## Analytical discipline

- Distinguish unique payment transactions (intents) from individual payment attempts.
- State the denominator for every rate.
- Display sample sizes with segment-level rates.
- Treat associations as investigative leads, not causal proof.
- Separate failed attempts from failed transactions.
- Do not present synthetic results as actual PhonePe or NPCI performance.

## Project status

- [x] Business problem and scope defined
- [x] Synthetic dataset generated
- [x] Data dictionary and KPI definitions documented
- [x] MySQL schema and starter analysis queries prepared
- [x] Data imported and initial validation completed
- [x] Bank, failure-reason, retry, hourly and merchant-category analysis completed
- [x] Findings and recommendations documented
- [ ] Validate retry recovery using ordered attempt histories
- [ ] Complete latency and P95 analysis
- [ ] Build Power BI dashboard
- [ ] Final portfolio review

## Author

Ankitha G Nayaka
