-- ============================================================
-- Healthcare Operations Analytics
-- Step 1: Environment Setup
-- ============================================================

-- Create Warehouse
CREATE WAREHOUSE health_ops_wh
    WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE;

USE WAREHOUSE health_ops_wh;

-- Create Database
CREATE DATABASE health_ops_db;

USE health_ops_db;

-- Create Schema
CREATE SCHEMA health_ops_schema;

USE SCHEMA health_ops_schema;
