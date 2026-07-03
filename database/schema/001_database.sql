/*
=========================================================
Project  : MediFlow HMS
Module   : Database Initialization
Version  : 1.0
Author   : Ramesh Kumar
=========================================================
*/

-- Drop database if exists
DROP DATABASE IF EXISTS mediflow_hms;

-- Create Database
CREATE DATABASE mediflow_hms
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Select Database
USE mediflow_hms;

-- Verify Database
SELECT DATABASE() AS current_database;