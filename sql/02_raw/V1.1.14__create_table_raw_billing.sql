-- ============================================================================
-- Script     : V1.1.14__create_table_raw_billing.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_BILLING
-- Holds      : Customer invoices
-- Grain      : One row per invoice per file
-- Source     : billing CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_BILLING
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_BILLING (
    invoice_id          VARCHAR(20),
    customer_id         VARCHAR(20),
    billing_period      VARCHAR(10),
    plan_id             VARCHAR(20),
    usage_charges       VARCHAR(20),
    tax_amount          VARCHAR(20),
    total_amount        VARCHAR(20),
    invoice_date        VARCHAR(20),
    due_date            VARCHAR(20),
    invoice_status      VARCHAR(20),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Customer invoices';
