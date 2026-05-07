# Telco Database Project (Docker-Based Setup)

## Project Overview

This project focuses on designing and querying a telecommunications database using SQL, with an additional emphasis on creating a reproducible database environment using Docker.

The main objective is to analyze customer behavior, tariff distribution, usage statistics, missing records, and payment statuses based on imported CSV datasets.

The database environment is created using Oracle XE running inside a Docker container and managed through DBeaver. Data is imported from CSV files into relational tables, and SQL queries are written to answer analytical questions about the telecom system.

---

## Database Structure

The project consists of three main tables. Table names are singular according to the review requirements.

### 1. tariff

Stores information about available tariff plans.

- tariff_id (Primary Key)  
- name  
- monthly_fee  
- data_limit  
- minute_limit  
- sms_limit  

---

### 2. customer

Stores customer information and each customer's selected tariff.

- customer_id (Primary Key)  
- name  
- city  
- signup_date  
- tariff_id (Foreign Key)  

The `signup_date` field is defined as `TIMESTAMP` to support detailed date and time information.

---

### 3. monthly_record

Stores monthly usage and payment information for each customer.

- id (Primary Key)  
- customer_id (Foreign Key)  
- data_usage  
- minute_usage  
- sms_usage  
- payment_status  

---

## Technologies Used

- Oracle XE (Docker container)  
- Docker & Docker Compose  
- DBeaver  
- SQL  
- CSV data files  

---

## Docker Setup

The database environment is configured using Docker Compose.

Start the system with:

docker compose up -d

Stop the system:

docker compose down

Reset everything (including data):

docker compose down -v

This setup ensures that the database environment can be easily reproduced on any system without manual installation.

---

## Automated Database Initialization

Database tables are automatically created using SQL scripts placed in the `docker/init` directory.

- 01_create_tables.sql → Creates all tables  

These scripts are executed automatically when the container is initialized for the first time.

---

## Data Import

Instead of using seed scripts, data is imported from CSV files using DBeaver.

The following files are used:

- tariff.csv  
- customer.csv  
- monthly.csv  

Each file is mapped carefully to its corresponding table, ensuring that primary key and foreign key relationships are correctly preserved.

This approach allows working with larger and more realistic datasets, which improves the quality of analysis.

---

## Implemented Queries

The project includes SQL queries for:

- Customers subscribed to a specific tariff  
- Newest customer analysis  
- Tariff distribution analysis  
- Earliest customer signup analysis  
- Missing monthly record detection  
- City-based distribution analysis  
- 75% data usage analysis  
- Full package limit usage analysis  
- Unpaid payment analysis  
- Payment status distribution by tariff  

All queries are implemented and documented in the `SOLUTIONS.sql` file.

---

## Review-Based Improvements

The project was improved based on review feedback:

- Table names were converted to singular form  
- `name` fields were expanded to `VARCHAR2(250)`  
- `signup_date` was updated to `TIMESTAMP`  
- Foreign key columns were indexed for performance  
- Redundant indexes were avoided  
- Query performance was improved  
- Edge cases such as zero limits were handled  
- Aggregation queries were optimized using `COUNT(m.id)`  

---

## Screenshots Guide

The following steps are documented with screenshots:

- Running Docker (docker compose up -d)  
- Active container (docker ps)  
- Database ready state  
- DBeaver connection  
- Table creation verification  
- CSV import process  
- Query execution results  

---

## Project Files

- docker-compose.yml → Docker configuration  
- docker/init/01_create_tables.sql → Table creation script  
- SOLUTIONS.sql → SQL queries and explanations  
- README.md → Project documentation  

---

## Conclusion

This project demonstrates how SQL and Docker can be used together to design, manage, and analyze a real-world telecommunications database.

It highlights relational database design, container-based environments, CSV data import, foreign key relationships, indexing, and efficient query writing.

Additionally, Docker ensures that the database environment is portable, consistent, and easy to reproduce across different systems.
