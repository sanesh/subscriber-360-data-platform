-- ============================================================================
-- Script     : V1.1.1__create_schema_raw.sql
-- Story      : S360-101 Database, schemas and RAW tables
-- Purpose    : Create the RAW schema
-- Holds      : RAW tables, file format and external stages
-- Depends on : V1.1.0__create_database.sql
-- Runs       : Once per environment, deployed by schemachange
-- Re-run     : Safe, uses IF NOT EXISTS
-- Verify     : SHOW SCHEMAS LIKE 'RAW' IN DATABASE SUBSCRIBER_360_{{ env }}
-- Author     : Jitendra Chauhan
-- Created    : 2026-12-25
-- ============================================================================

USE DATABASE SUBSCRIBER_360_{{ env }};

CREATE SCHEMA IF NOT EXISTS RAW
  COMMENT = 'Landing layer, same columns as the source files';
