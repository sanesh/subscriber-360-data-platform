-- ============================================================================
-- Script     : V1.1.16__create_table_raw_support_tickets.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_SUPPORT_TICKETS
-- Holds      : Customer support tickets
-- Grain      : One row per ticket per file
-- Source     : support_tickets CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_SUPPORT_TICKETS
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_SUPPORT_TICKETS (
    ticket_id           VARCHAR(20),
    customer_id         VARCHAR(20),
    opened_at           VARCHAR(30),
    closed_at           VARCHAR(30),
    category            VARCHAR(50),
    priority            VARCHAR(10),
    ticket_status       VARCHAR(20),
    channel             VARCHAR(20),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Customer support tickets';
