-- ============================================================================
-- Script     : V1.1.6__create_schema_audit_ctl.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the AUDIT_CTL schema
-- Holds      : Audit tables, monitoring views and audit procedures
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'AUDIT_CTL' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS AUDIT_CTL
  COMMENT = 'Job master, run log and error log';
