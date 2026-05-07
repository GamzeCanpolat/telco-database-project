-- =========================================================
-- TABLE_CREATION_SCRIPTS.sql
-- Telco Database Project - Table Creation Scripts
-- Oracle XE / DBeaver
-- =========================================================
ALTER SESSION SET CONTAINER = XEPDB1;
ALTER SESSION SET CURRENT_SCHEMA = GAMZE;


-- =========================================================
-- 1. Tariff Table
-- Stores available tariff/package information.
-- =========================================================
CREATE TABLE tariff (
    tariff_id NUMBER PRIMARY KEY,
    name VARCHAR2(250),
    monthly_fee NUMBER,
    data_limit NUMBER,
    minute_limit NUMBER,
    sms_limit NUMBER
);

-- =========================================================
-- 2. Customer Table
-- Stores customer information and the tariff selected by each customer.
-- Index for tariff_id for performance.
-- =========================================================
CREATE TABLE customer (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(250),
    city VARCHAR2(100),
    signup_date TIMESTAMP,
    tariff_id NUMBER,
    CONSTRAINT fk_customer_tariff
        FOREIGN KEY (tariff_id) REFERENCES tariff(tariff_id)
);

CREATE INDEX idx_customer_tariff_id
ON customer(tariff_id);

-- =========================================================
-- 3. Monthly Record Table
-- Stores monthly usage and payment information for customers.
-- Index for customer_id for performance.
-- =========================================================
CREATE TABLE monthly_record (
    id NUMBER PRIMARY KEY,
    customer_id NUMBER,
    data_usage NUMBER,
    minute_usage NUMBER,
    sms_usage NUMBER,
    payment_status VARCHAR2(20),
    CONSTRAINT fk_record_customer
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE INDEX idx_record_customer_id
ON monthly_record(customer_id);
