-- ============================================================================
-- Script     : V1.1.8__create_schema_orchestration.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the ORCHESTRATION schema
-- Holds      : Load tasks and merge tasks
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'ORCHESTRATION' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS ORCHESTRATION
  COMMENT = 'Scheduled tasks';
