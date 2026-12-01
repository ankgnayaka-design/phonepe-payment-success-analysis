# Data Dictionary

All records in this project are synthetic and generated for portfolio demonstration. They do not represent PhonePe or any real payment provider.

## banks.csv — 8 rows
| Column | Type | Description |
|---|---|---|
| bank_id | INT | Unique bank identifier; primary key |
| bank_name | VARCHAR | Synthetic bank label |
| bank_type | VARCHAR | Broad bank classification |
| bank_tier | VARCHAR | Synthetic tier grouping |

## merchants.csv — 80 rows
| Column | Type | Description |
|---|---|---|
| merchant_id | INT | Unique merchant identifier; primary key |
| merchant_name | VARCHAR | Synthetic merchant label |
| merchant_category | VARCHAR | Merchant industry category |
| region | VARCHAR | Indian city/region assigned to merchant |
| merchant_size | VARCHAR | Small, Medium or Large synthetic segment |
| onboarded_date | DATE | Synthetic onboarding date |

## platforms.csv — 3 rows
| Column | Type | Description |
|---|---|---|
| platform_id | INT | Unique platform identifier; primary key |
| platform_name | VARCHAR | Android, iOS or Web |
| channel | VARCHAR | App or Browser |

## transactions.csv — 20,000 rows
| Column | Type | Description |
|---|---|---|
| transaction_id | VARCHAR | Unique payment intent identifier; primary key |
| transaction_timestamp | DATETIME | Time of the payment intent |
| amount_inr | DECIMAL | Transaction amount in INR |
| bank_id | INT | Foreign key to banks |
| merchant_id | INT | Foreign key to merchants |
| platform_id | INT | Foreign key to platforms |
| final_status | VARCHAR | Final outcome: SUCCESS or FAILED |
| attempt_count | TINYINT | Number of attempts for the payment intent |

## payment_attempts.csv — variable rows
| Column | Type | Description |
|---|---|---|
| attempt_id | VARCHAR | Unique attempt identifier; primary key |
| transaction_id | VARCHAR | Foreign key to transactions |
| attempt_number | TINYINT | Attempt sequence for the payment intent |
| attempt_timestamp | DATETIME | Timestamp recorded for the attempt |
| response_code | VARCHAR | Synthetic response code |
| response_description | VARCHAR | Human-readable synthetic response description |
| attempt_status | VARCHAR | SUCCESS or FAILED for this attempt |
| latency_ms | INT | Synthetic attempt processing latency in milliseconds |

## Synthetic response codes
| Code | Description |
|---|---|
| 00 | Success |
| U30 | Issuer unavailable |
| Z9 | Insufficient funds |
| T01 | Transaction timeout |
| B12 | Bank limit exceeded |
| R05 | Risk / suspected fraud |

## Relationships
- banks (1) → transactions (many)
- merchants (1) → transactions (many)
- platforms (1) → transactions (many)
- transactions (1) → payment_attempts (many)

## Important analytical caveats
- The dataset is synthetic. Response codes and descriptions are illustrative, not official NPCI or PhonePe codes.
- A transaction is a payment intent; a payment attempt is an individual processing try. Do not count attempts as unique transactions.
- The dataset covers 1–30 October 2025 and is designed to contain patterns for analytical practice.
- Merchant, bank and region names are synthetic labels/categories.
- Latency is simulated and should not be treated as an industry benchmark.
