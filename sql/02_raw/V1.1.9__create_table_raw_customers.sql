-- ============================================================================
-- Script     : V1.1.9__create_table_raw_customers.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_CUSTOMERS
-- Holds      : Customer master records from the CRM system
-- Grain      : One row per customer per file
-- Source     : customers CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_CUSTOMERS
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_CUSTOMERS (
    customer_id         VARCHAR(20),
    first_name          VARCHAR(100),
    last_name           VARCHAR(100),
    date_of_birth       VARCHAR(20),
    national_id         VARCHAR(30),
    email               VARCHAR(200),
    phone_number        VARCHAR(30),
    address_line1       VARCHAR(200),
    city                VARCHAR(100),
    region              VARCHAR(50),
    postal_code         VARCHAR(20),
    plan_id             VARCHAR(20),
    activation_date     VARCHAR(20),
    account_status      VARCHAR(20),
    customer_segment    VARCHAR(30),
    credit_score        VARCHAR(10),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Customer master records from the CRM system';
