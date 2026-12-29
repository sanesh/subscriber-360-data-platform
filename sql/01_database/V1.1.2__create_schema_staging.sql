-- ============================================================================
-- Script     : V1.1.2__create_schema_staging.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the STAGING schema
-- Holds      : Typed tables, streams and load procedures
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'STAGING' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS STAGING
  COMMENT = 'Typed and deduplicated data, with streams';
