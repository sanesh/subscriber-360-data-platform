-- ============================================================================
-- Script     : V1.1.7__create_schema_error_schema.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the ERROR_SCHEMA schema
-- Holds      : Validation tables, views and procedures
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'ERROR_SCHEMA' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS ERROR_SCHEMA
  COMMENT = 'Data quality results and failed records';
