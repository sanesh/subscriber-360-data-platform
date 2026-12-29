-- ============================================================================
-- Script     : V1.1.5__create_schema_share_out.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the SHARE_OUT schema
-- Holds      : Secure views for the partner
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'SHARE_OUT' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS SHARE_OUT
  COMMENT = 'Secure views for data sharing';
