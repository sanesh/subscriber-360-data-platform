-- ============================================================================
-- Script     : V1.1.10__create_table_raw_plans.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the table RAW.RAW_PLANS
-- Holds      : Tariff plans with fees and allowances
-- Grain      : One row per plan per file
-- Source     : plans CSV files, landed in S3
-- Depends on : V1.1.1__create_schema_raw.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : DESC TABLE SUBSCRIBER_360_{{ env }}.RAW.RAW_PLANS
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};
USE SCHEMA RAW;

-- Source columns stay VARCHAR so a bad value never blocks a load.
-- source_file_name and _load_ts show where and when each row was loaded.
CREATE TABLE IF NOT EXISTS RAW.RAW_PLANS (
    plan_id             VARCHAR(20),
    plan_name           VARCHAR(100),
    plan_type           VARCHAR(20),
    monthly_fee         VARCHAR(20),
    data_limit_gb       VARCHAR(20),
    voice_minutes       VARCHAR(20),
    sms_count           VARCHAR(20),
    currency            VARCHAR(10),
    effective_date      VARCHAR(20),
    source_file_name    VARCHAR(500),
    _load_ts            TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Tariff plans with fees and allowances';
