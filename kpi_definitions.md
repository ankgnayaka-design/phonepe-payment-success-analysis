# KPI Definitions

## Primary business KPIs

| KPI | Definition | Grain / denominator | Why it matters |
|---|---|---|---|
| Transaction success rate | Successful payment intents / all completed payment intents × 100 | Transaction-level | Core payment reliability measure |
| Transaction failure rate | Failed payment intents / all completed payment intents × 100 | Transaction-level | Measures unsuccessful payment intents |
| Transaction volume | Count of unique transaction_id | Transaction-level | Measures payment activity |
| Total transaction value (TTV) | Sum of amount_inr for the defined transaction population | Transaction-level; state status filter | Measures attempted or successful value depending on definition |
| Average transaction value (ATV) | Sum of amount_inr / count of unique transaction_id | Transaction-level | Average payment size |
| First-attempt success rate | Payment intents successful on attempt 1 / payment intents with an attempt 1 × 100 | Transaction-level, first attempt | Measures first-try reliability |
| Retry recovery rate | Initially failed payment intents that later succeed / payment intents with failed first attempt × 100 | Transaction-level | Measures recovery after retry |
| Failure reason mix | Failed attempts by response reason / all failed attempts × 100 | Attempt-level | Helps prioritise failure investigation |
| Average attempt latency | Average latency_ms across attempts | Attempt-level | Indicates typical processing time |
| P95 attempt latency | 95th percentile of latency_ms across attempts | Attempt-level | Captures slower tail experiences |

## Required metric governance

1. Always label the denominator: transaction-level or attempt-level.
2. Distinguish attempted transaction value from successful transaction value.
3. Exclude pending transactions from the success-rate denominator unless the business explicitly defines otherwise. This dataset contains final SUCCESS/FAILED outcomes only.
4. When comparing banks or merchants, show transaction counts alongside rates to avoid overinterpreting small samples.
5. Do not infer causality from correlation. A bank with a lower success rate is an investigation lead, not proof that the bank caused the failures.
6. Treat the supplied response codes as synthetic labels, not official payment network codes.
7. Retry recovery is calculated at the payment-intent level, not by counting successful attempts as new transactions.
