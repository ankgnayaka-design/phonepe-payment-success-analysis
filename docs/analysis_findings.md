# Analysis Findings: UPI Payment Success Rate & Failure Analysis

**Tools:** MySQL 8.0  
**Dataset period:** 1–30 October 2025  
**Dataset:** Synthetic; 20,000 payment transactions and 21,240 payment-attempt records

> **Data disclaimer:** This is an independent portfolio exercise using synthetic data. It is not affiliated with, commissioned by, or based on internal PhonePe, NPCI, bank or merchant data. All bank labels, merchants and response codes are illustrative.

## 1. Executive summary

The analysis examined transaction success and failure, bank-level performance, payment-attempt response codes, retry outcomes, hourly patterns and merchant-category differences.

The overall transaction success rate was 94.37%. Bank E recorded the highest bank-level failure rate at 9.13%. Within Bank E's failed payment attempts, issuer-unavailability and transaction-timeout codes together represented 59.74% of the 462 failed attempts reviewed.

Bank E also had the highest transaction failure rate in seven of eight merchant categories. Its 06:00 failure rate was 13.00%, compared with 3.37% for Bank A at the same hour.

These results identify investigation priorities in this synthetic dataset. They do not establish the operational cause of failures.

## 2. Business questions

1. What proportion of payment transactions succeed or fail?
2. How does transaction failure rate vary by bank?
3. Which response codes account for the most failed payment attempts for the highest-failure bank?
4. What proportion of the multi-attempt cohort eventually succeeds?
5. Are there hours with elevated failure rates?
6. Do merchant categories show different failure patterns, and is Bank E's pattern unique?

## 3. Dataset and measurement approach

| Dataset | Records |
|---|---:|
| Transactions (payment intents) | 20,000 |
| Payment attempts | 21,240 |
| Synthetic banks | 8 |
| Synthetic merchants | 80 |
| Platforms | 3 |

The analysis uses two distinct measurement levels:

- **Transaction level:** one row per payment intent. Success rate and failure rate use unique transactions as their denominator.
- **Attempt level:** one row per payment attempt. Response-code counts measure failed attempts, not unique failed transactions.

Rates are calculated as a percentage of the stated denominator. Rounded percentages may not sum to exactly 100%.

## 4. KPI results

| KPI | Result | Denominator |
|---|---:|---|
| Overall success rate | 94.37% | 20,000 transactions |
| Overall failure rate | 5.64% | 20,000 transactions |
| Bank E failure rate | 9.13% | 2,497 Bank E transactions |
| Bank E retry recovery rate | 38.10% | 189 transactions in the analysed multi-attempt cohort |
| Bank E failure rate at 06:00 | 13.00% | 100 Bank E transactions at 06:00 |

The overall success and failure percentages are independently rounded.

## 5. Bank-level performance

| Bank | Transactions | Failed transactions | Failure rate |
|---|---:|---:|---:|
| Bank E | 2,497 | 228 | 9.13% |
| Bank D | 2,532 | 179 | 7.07% |
| Bank G | 2,574 | 166 | 6.45% |
| Bank B | 2,504 | 139 | 5.55% |
| Bank H | 2,498 | 122 | 4.88% |
| Bank C | 2,505 | 107 | 4.27% |
| Bank F | 2,419 | 103 | 4.26% |
| Bank A | 2,471 | 83 | 3.36% |

**Finding:** Bank E has the highest failure rate (9.13%) and Bank A the lowest (3.36%). Bank E's rate is approximately 2.7 times Bank A's. Bank E is therefore the first bank to prioritise for further investigation.

## 6. Bank E failed-attempt response codes

| Response code | Description | Failed attempts | Share of 462 |
|---|---|---:|---:|
| U30 | Issuer unavailable | 142 | 30.74% |
| T01 | Transaction timeout | 134 | 29.00% |
| Z9 | Insufficient funds | 87 | 18.83% |
| B12 | Bank limit exceeded | 60 | 12.99% |
| R05 | Risk / suspected fraud | 39 | 8.44% |
| **Total** | | **462** | **100.00%** |

**Finding:** U30 and T01 together account for 276 of 462 failed attempts (59.74%). This makes issuer availability and timeout behaviour useful areas for investigation. These are attempt counts; they must not be presented as 462 distinct failed transactions.

## 7. Bank E retry cohort

| Metric | Result |
|---|---:|
| Transactions in analysed multi-attempt cohort | 189 |
| Eventually successful / recovered | 72 |
| Still failed | 117 |
| Recovery rate | 38.10% |

**Finding:** 72 of the 189 transactions in the analysed multi-attempt cohort ended in success, giving a 38.10% recovery rate.

**Measurement caveat:** The query selected transactions with more than one attempt and split them by final status. Before calling this a definitive retry-recovery KPI in a production analysis, validate the attempt sequence to confirm that each recovered transaction had a failed earlier attempt followed by a successful later attempt. The 189-row cohort is not the same denominator as all 228 Bank E failed transactions.

## 8. Bank E hourly pattern

| Hour | Transactions | Failed transactions | Failure rate |
|---|---:|---:|---:|
| 06:00 | 100 | 13 | 13.00% |
| 18:00 | 107 | 13 | 12.15% |
| 00:00 | 107 | 13 | 12.15% |
| 21:00 | 116 | 14 | 12.07% |

06:00 had the highest observed hourly failure rate in the supplied Bank E results. At 06:00, Bank E's rate was 13.00%, while Bank A's was 3.37%.

A cross-bank comparison at 06:00 showed:

| Bank | Transactions | Failed | Failure rate |
|---|---:|---:|---:|
| Bank E | 100 | 13 | 13.00% |
| Bank H | 95 | 6 | 6.32% |
| Bank B | 119 | 7 | 5.88% |
| Bank F | 91 | 5 | 5.49% |
| Bank C | 104 | 5 | 4.81% |
| Bank D | 95 | 4 | 4.21% |
| Bank G | 99 | 4 | 4.04% |
| Bank A | 89 | 3 | 3.37% |

**Finding:** Bank E is an outlier at 06:00 in this dataset. This is a time-associated pattern, not proof of an outage or a causal bank-side issue.

### Bank E failed attempts at 06:00

| Response code | Description | Failed attempts |
|---|---|---:|
| T01 | Transaction timeout | 6 |
| U30 | Issuer unavailable | 4 |
| B12 | Bank limit exceeded | 4 |
| R05 | Risk / suspected fraud | 2 |
| Z9 | Insufficient funds | 2 |
| **Total** | | **18** |

T01 and U30 account for 10 of 18 failed attempts (55.56%) at this hour. There are 18 failed attempts but 13 failed transactions in the transaction-level hourly result because one transaction can have multiple attempts.

## 9. Merchant-category performance for Bank E

| Category | Transactions | Failed | Failure rate |
|---|---:|---:|---:|
| E-commerce | 319 | 36 | 11.29% |
| Grocery | 323 | 32 | 9.91% |
| Healthcare | 315 | 31 | 9.84% |
| Education | 308 | 29 | 9.42% |
| Travel | 348 | 32 | 9.20% |
| Entertainment | 284 | 24 | 8.45% |
| Food & Beverage | 300 | 25 | 8.33% |
| Utilities | 300 | 19 | 6.33% |

E-commerce has the highest failure rate for Bank E (11.29%); Utilities has the lowest (6.33%).

## 10. Cross-bank category comparison

Bank E had the highest failure rate in seven of eight merchant categories. Utilities was the exception: Bank D recorded 8.22%, compared with Bank E's 6.33%.

**Finding:** Bank E's elevated failure pattern is not limited to e-commerce in this dataset. However, category-level comparisons do not establish whether merchant mix, transaction characteristics or bank processing behaviour explains the differences.

## 11. Business recommendations

1. **Prioritise Bank E for investigation.** Review its elevated transaction failure rate against bank-level and time-level benchmarks.
2. **Investigate temporary technical failure patterns.** Examine U30 issuer-unavailability and T01 timeout events, including timestamp sequences and latency.
3. **Validate retry effectiveness.** Measure failed-first-attempt to successful-later-attempt transitions using attempt sequence data. Apply retries only to eligible temporary failures.
4. **Monitor hourly performance.** Add alerting for sustained deviations, with 06:00 as an initial investigation window in this dataset.
5. **Review merchant-category variation.** Investigate E-commerce and other higher-failure categories, while comparing merchant-level sample sizes and transaction mix.
6. **Preserve risk controls.** Review R05 outcomes without weakening fraud-prevention rules to improve the headline success rate.

## 12. Limitations and next steps

- The dataset, labels and response codes are synthetic and illustrative.
- The findings are not PhonePe or NPCI operational metrics.
- Correlation and segment differences do not establish causation.
- Attempt-level and transaction-level denominators differ.
- Retry recovery should be validated against ordered attempt histories.
- No monetary loss, customer impact or revenue impact has been estimated.
- The next analytical extensions are latency/P95 analysis, merchant-level investigation, and a dashboard with clear denominators and sample sizes.

## 13. Skills demonstrated

MySQL 8.0, multi-table joins, conditional aggregation, CASE expressions, subqueries, date/time functions, KPI design, segmentation, retry analysis, data interpretation, and evidence-based business recommendations.
