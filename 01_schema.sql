-- Project 01: UPI Payment Success Rate & Failure Analysis
-- MySQL 8.0+
CREATE DATABASE IF NOT EXISTS fintech_payments;
USE fintech_payments;

DROP TABLE IF EXISTS payment_attempts;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS platforms;
DROP TABLE IF EXISTS merchants;
DROP TABLE IF EXISTS banks;

CREATE TABLE banks (
    bank_id INT PRIMARY KEY,
    bank_name VARCHAR(100) NOT NULL,
    bank_type VARCHAR(50),
    bank_tier VARCHAR(20)
);

CREATE TABLE merchants (
    merchant_id INT PRIMARY KEY,
    merchant_name VARCHAR(100) NOT NULL,
    merchant_category VARCHAR(60),
    region VARCHAR(60),
    merchant_size VARCHAR(20),
    onboarded_date DATE
);

CREATE TABLE platforms (
    platform_id INT PRIMARY KEY,
    platform_name VARCHAR(30) NOT NULL,
    channel VARCHAR(30)
);

CREATE TABLE transactions (
    transaction_id VARCHAR(20) PRIMARY KEY,
    transaction_timestamp DATETIME NOT NULL,
    amount_inr DECIMAL(12,2) NOT NULL,
    bank_id INT NOT NULL,
    merchant_id INT NOT NULL,
    platform_id INT NOT NULL,
    final_status VARCHAR(10) NOT NULL,
    attempt_count TINYINT NOT NULL,
    CONSTRAINT fk_tx_bank FOREIGN KEY (bank_id) REFERENCES banks(bank_id),
    CONSTRAINT fk_tx_merchant FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id),
    CONSTRAINT fk_tx_platform FOREIGN KEY (platform_id) REFERENCES platforms(platform_id),
    CHECK (final_status IN ('SUCCESS','FAILED')),
    CHECK (attempt_count >= 1)
);

CREATE TABLE payment_attempts (
    attempt_id VARCHAR(20) PRIMARY KEY,
    transaction_id VARCHAR(20) NOT NULL,
    attempt_number TINYINT NOT NULL,
    attempt_timestamp DATETIME NOT NULL,
    response_code VARCHAR(10) NOT NULL,
    response_description VARCHAR(100),
    attempt_status VARCHAR(10) NOT NULL,
    latency_ms INT NOT NULL,
    CONSTRAINT fk_attempt_tx FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id),
    UNIQUE KEY uq_transaction_attempt (transaction_id, attempt_number),
    CHECK (attempt_status IN ('SUCCESS','FAILED'))
);

CREATE INDEX idx_tx_timestamp ON transactions(transaction_timestamp);
CREATE INDEX idx_tx_bank ON transactions(bank_id);
CREATE INDEX idx_tx_merchant ON transactions(merchant_id);
CREATE INDEX idx_attempt_code ON payment_attempts(response_code);
CREATE INDEX idx_attempt_timestamp ON payment_attempts(attempt_timestamp);

-- Load CSVs using MySQL Workbench Table Data Import Wizard, or LOAD DATA LOCAL INFILE.
-- Import dimensions first, then transactions, then payment_attempts.
