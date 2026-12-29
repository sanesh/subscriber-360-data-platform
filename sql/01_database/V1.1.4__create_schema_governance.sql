-- ============================================================================
-- Script     : V1.1.4__create_schema_governance.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the GOVERNANCE schema
-- Holds      : Tags, masking policies and row access policies
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'GOVERNANCE' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS GOVERNANCE
  COMMENT = 'Tags, masking and row access policies';
