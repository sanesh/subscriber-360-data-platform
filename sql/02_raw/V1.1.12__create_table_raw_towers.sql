-- ============================================================================
-- Script     : V1.1.12__create_table_raw_towers.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_TOWERS
-- Holds      : Network towers with location and capacity
-- Grain      : One row per tower per file
-- Source     : towers CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_TOWERS
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_TOWERS (
    tower_id            VARCHAR(20),
    region              VARCHAR(50),
    latitude            VARCHAR(20),
    longitude           VARCHAR(20),
    capacity_mbps       VARCHAR(20),
    tower_status        VARCHAR(20),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Network towers with location and capacity';
