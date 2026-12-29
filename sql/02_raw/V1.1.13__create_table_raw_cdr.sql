-- ============================================================================
-- Script     : V1.1.13__create_table_raw_cdr.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_CDR
-- Holds      : Call detail records: voice, SMS and data usage
-- Grain      : One row per call or session
-- Source     : cdr CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_CDR
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_CDR (
    cdr_id              VARCHAR(40),
    customer_id         VARCHAR(20),
    call_type           VARCHAR(10),
    origin_number       VARCHAR(30),
    destination_number  VARCHAR(30),
    cell_tower_id       VARCHAR(20),
    call_start_ts       VARCHAR(30),
    call_end_ts         VARCHAR(30),
    duration_seconds    VARCHAR(20),
    data_volume_mb      VARCHAR(20),
    roaming_flag        VARCHAR(5),
    region              VARCHAR(50),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Call detail records: voice, SMS and data usage';
