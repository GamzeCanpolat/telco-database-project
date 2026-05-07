-- =========================================================
-- SOLUTIONS.sql
-- Telco Database Project - SQL Solutions
-- Oracle XE / DBeaver
-- =========================================================

-- =========================================================
-- 1.1 List the customers who are subscribed to the 'Kobiye Destek' tariff.
-- This query lists all customers who are subscribed to the tariff named 'Kobiye Destek'.
-- It joins the customers table with the tariffs table by using the tariff_id field.
-- After the join operation, it filters the records and returns only the customers that belong to this tariff.
SELECT c.customer_id,
       c.name AS customer_name,
       c.city,
       c.signup_date,
       t.name AS tariff_name
FROM customer c
JOIN tariff t ON c.tariff_id = t.tariff_id
WHERE t.name = 'Kobiye Destek';


-- =========================================================
-- 1.2 Find the newest customer who subscribed to the 'Kobiye Destek' tariff.
-- This query finds the most recent customer who subscribed to the 'Kobiye Destek' tariff.
-- It first joins the customers and tariffs tables, then filters the rows for the related tariff.
-- It uses MAX(signup_date) as an additional join/filter condition. 
-- And only selecting the customer records with the most recent signup date for each tariff.
SELECT c.customer_id,
       c.name AS customer_name,
       c.city,
       c.signup_date,
       t.name AS tariff_name
FROM tariff t
JOIN customer c ON c.tariff_id = t.tariff_id
 and c.signup_date = (select max(signup_date) from customer where tariff_id = c.tariff_id ) 
WHERE t.name = 'Kobiye Destek';


-- =========================================================
-- 2.1 Find the distribution of tariffs among customers.
-- This query shows how many customers are subscribed to each tariff.
-- It uses a LEFT JOIN so that tariffs with no customers can still be displayed in the result.
-- The query groups the records by tariff and counts the number of customers for each one.
-- Ordering is done by tariff_id for clearer reporting.
SELECT t.tariff_id,
       t.name AS tariff_name,
       COUNT(c.customer_id) AS customer_count
FROM tariff t
LEFT JOIN customer c ON t.tariff_id = c.tariff_id
GROUP BY t.tariff_id, t.name
ORDER BY t.tariff_id;


-- =========================================================
-- 3.1 Identify the earliest customers to sign up.
-- This query finds the customers who have the earliest signup date in the system.
-- The minimum signup date is obtained with a subquery using the MIN function.
-- Then, all customers having that same earliest date are listed in the result.
SELECT c.customer_id,
       c.name AS customer_name,
       c.city,
       c.signup_date,
       c.tariff_id
FROM customer c
WHERE c.signup_date = (
    SELECT MIN(signup_date)
    FROM customer
);


-- =========================================================
-- 3.2 Find the city distribution of the earliest customers.
-- This query analyzes in which cities the earliest registered customers are located.
-- It filters the customers table by the minimum signup date found in the subquery.
-- After filtering, it groups the rows by city and counts how many earliest customers belong to each city.
-- The result is ordered alphabetically by city for clearer city-based reporting.
SELECT c.city,
       COUNT(*) AS total_count
FROM customer c
WHERE c.signup_date = (
    SELECT MIN(signup_date)
    FROM customer
)
GROUP BY c.city
ORDER BY c.city;


-- =========================================================
-- 4.1 Identify the IDs of customers whose monthly records are missing.
-- This query finds the customers who do not have a matching record in the monthly_records table.
-- A LEFT JOIN is used to keep all customers even if they have no monthly record.
-- If the joined monthly_records value is NULL, it means that customer has a missing monthly record.
SELECT c.customer_id
FROM customer c
LEFT JOIN monthly_record m ON c.customer_id = m.customer_id
WHERE m.customer_id IS NULL
ORDER BY c.customer_id;


-- =========================================================
-- 4.2 Find the city distribution of customers with missing monthly records.
-- This query shows the city-based distribution of customers who are missing monthly records.
-- It again uses a LEFT JOIN between customers and monthly_records to detect missing rows.
-- The result is grouped by city so that the number of missing customers in each city can be counted.
-- The result is ordered alphabetically by city.
SELECT c.city,
       COUNT(*) AS total_count
FROM customer c
LEFT JOIN monthly_record m ON c.customer_id = m.customer_id
WHERE m.customer_id IS NULL
GROUP BY c.city
ORDER BY c.city;


-- =========================================================
-- 5.1 Find customers who have used at least 75% of their data limit.

-- This query identifies customers whose data usage has reached at least 75 percent of their tariff limit.
-- It joins customers, tariffs, and monthly_records tables in order to compare usage with tariff quota.
-- The WHERE clause checks whether the current data usage is greater than or equal to 75% of the data limit.
-- data_limit > 0 is added to avoid returning invalid zero-limit tariff cases.
SELECT c.customer_id,
       c.name AS customer_name,
       t.name AS tariff_name,
       m.data_usage,
       t.data_limit
FROM customer c
JOIN tariff t ON c.tariff_id = t.tariff_id
JOIN monthly_record m ON c.customer_id = m.customer_id
WHERE t.data_limit > 0
  AND m.data_usage >= t.data_limit * 0.75
ORDER BY c.customer_id;


-- =========================================================
-- 5.2 Identify customers who have completely exhausted all package limits.

-- This query finds the customers who have fully used all of their package resources.
-- Only customers whose usage values are greater than or equal to all three limits are returned.
-- It compares the monthly data, minute, and SMS usages with the corresponding tariff limits.
-- All limits are checked with AND because the query asks for customers who finished all package limits.
-- Zero-limit tariffs are excluded for safer analysis.
SELECT c.customer_id,
       c.name AS customer_name,
       t.name AS tariff_name,
       m.data_usage,
       t.data_limit,
       m.minute_usage,
       t.minute_limit,
       m.sms_usage,
       t.sms_limit
FROM customer c
JOIN tariff t ON c.tariff_id = t.tariff_id
JOIN monthly_record m ON c.customer_id = m.customer_id
WHERE t.data_limit > 0
  AND t.minute_limit > 0
  AND t.sms_limit > 0
  AND m.data_usage >= t.data_limit
  AND m.minute_usage >= t.minute_limit
  AND m.sms_usage >= t.sms_limit
ORDER BY c.customer_id;


-- =========================================================
-- 6.1 Find the customers who have unpaid fees.
-- This query lists the customers whose payment status is marked as UNPAID.
-- It joins the customers table with the monthly_records table using the customer_id field.
-- Then, it filters the rows and returns only the customers whose payment has not been completed.
SELECT c.customer_id,
       c.name AS customer_name,
       c.city,
       m.payment_status
FROM customer c
JOIN monthly_record m ON c.customer_id = m.customer_id
WHERE m.payment_status = 'UNPAID'
ORDER BY c.customer_id;


-- =========================================================
-- 6.2 Find the distribution of payment statuses across tariffs.
-- This query shows the distribution of payment statuses across different tariffs.
-- It joins the customers, tariffs, and monthly_records tables using the related key fields.
-- Then, it groups the result by tariff and payment status to calculate how many customers are in each category.

SELECT t.name AS tariff_name,
       m.payment_status,
       COUNT(m.id) AS total_count
FROM tariff t
JOIN customer c ON t.tariff_id = c.tariff_id
JOIN monthly_record m ON c.customer_id = m.customer_id
GROUP BY t.tariff_id, t.name, m.payment_status
ORDER BY t.name, total_count DESC;
