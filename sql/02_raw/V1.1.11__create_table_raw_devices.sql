-- ============================================================================
-- Script     : V1.1.11__create_table_raw_devices.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_DEVICES
-- Holds      : Handsets linked to customers
-- Grain      : One row per device per file
-- Source     : devices CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_DEVICES
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_DEVICES (
    device_id           VARCHAR(20),
    imei                VARCHAR(30),
    customer_id         VARCHAR(20),
    device_model        VARCHAR(100),
    device_os           VARCHAR(50),
    activation_date     VARCHAR(20),
    device_status       VARCHAR(20),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Handsets linked to customers';
