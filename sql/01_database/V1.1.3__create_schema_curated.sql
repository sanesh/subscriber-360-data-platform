-- ============================================================================
-- Script     : V1.1.3__create_schema_curated.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the CURATED schema
-- Holds      : Dimensions, facts and reporting views
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'CURATED' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS CURATED
  COMMENT = 'Dimensions and facts for reporting';
