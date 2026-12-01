# Project 01 — UPI Payment Success Rate & Failure Analysis

## Executive brief
A fictional digital payments platform wants to understand the drivers of unsuccessful UPI payment intents. The analyst has been asked to quantify payment reliability, isolate where failures are concentrated, assess retry recovery and latency, and recommend evidence-based interventions.

## Business problem
Payment reliability affects customer trust, merchant experience and the operational load of support and engineering teams. Leadership needs a clear view of transaction success performance and the strongest investigative leads behind failed payment attempts.

## Project objective
Use transaction-level and attempt-level data to:
1. Establish a reliable baseline for payment success and failure.
2. Compare performance across banks, merchant categories, regions, platforms and time periods.
3. Understand the composition of failed attempts using response codes.
4. Measure first-attempt success and retry recovery.
5. Examine latency distribution, including P95.
6. Translate findings into prioritised recommendations and measurable follow-up KPIs.

## Key business questions
- What is the overall transaction-level success rate?
- How does success rate change by day and hour?
- Which banks and merchant categories have lower success rates?
- Are failure patterns different by platform, region or transaction amount?
- Which response codes account for the largest share of failed attempts?
- How often do retries recover initially failed payment intents?
- Does latency vary by response code, bank or time window?
- Which segments should be investigated first, considering both failure rate and transaction volume?

## Scope
In scope:
- 20,000 synthetic payment intents over 1–30 October 2025.
- 8 synthetic bank labels, 80 synthetic merchants, 3 platforms.
- Attempt-level response code and latency analysis.
- MySQL analysis and Power BI reporting.

Out of scope:
- Real PhonePe or NPCI performance.
- Actual bank integrations or production incident logs.
- Customer personal information.
- Causal claims about a bank, merchant or platform.

## Initial hypotheses to test (not findings)
- Payment success may vary by bank.
- Failure rates may be higher during evening peak hours.
- Web transactions may behave differently from app transactions.
- Some initially failed payment intents may recover after retry.
- Timeout and issuer-unavailable codes may be important contributors to failed attempts.

## Expected outputs
- Reproducible MySQL schema and analysis queries.
- Documented dataset and KPI definitions.
- Power BI dashboard with executive and diagnostic views.
- Findings report with quantified evidence, limitations and recommendations.

## Data and ethics note
All data is synthetic and generated solely for this portfolio. No PhonePe, NPCI, bank or merchant internal data is used. All labels and response codes are illustrative.
