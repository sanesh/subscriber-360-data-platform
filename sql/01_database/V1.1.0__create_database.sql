-- ============================================================================
-- Script     : V1.1.0__create_database.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the project database, one per environment
-- Depends on : None, this is the first script
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW DATABASES LIKE 'SUBSCRIBER_360_{{ env }}'
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

-- {{ env }} is replaced with DEV, UAT or PROD during deployment
CREATE DATABASE IF NOT EXISTS SUBSCRIBER_360_{{ env }}
  COMMENT = 'Subscriber 360 data platform';
