-- ============================================================================
-- Script     : V1.1.15__create_table_raw_payments.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_PAYMENTS
-- Holds      : Payments received against invoices
-- Grain      : One row per payment
-- Source     : payments CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_PAYMENTS
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_PAYMENTS (
    payment_id          VARCHAR(20),
    invoice_id          VARCHAR(20),
    customer_id         VARCHAR(20),
    payment_date        VARCHAR(20),
    amount              VARCHAR(20),
    payment_method      VARCHAR(30),
    card_last4          VARCHAR(10),
    payment_status      VARCHAR(20),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Payments received against invoices';
