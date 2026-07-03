# MediFlow HMS Database Standards

## Version

1.0

---

# Purpose

This document defines the database standards and conventions for the MediFlow HMS project. All developers must follow these standards while designing tables, writing SQL scripts, creating relationships, and maintaining the database.

---

# Database Information

Database Name: mediflow_hms

Database Engine: MySQL 8

Storage Engine: InnoDB

Character Set: utf8mb4

Collation: utf8mb4_unicode_ci

Time Zone: UTC

---

# Naming Convention

## Database

Use lowercase.

Example:

mediflow_hms

---

## Tables

Use plural names.

Examples:

users

patients

appointments

departments

doctors

Never use singular table names.

---

## Columns

Use snake_case.

Examples:

first_name

last_name

date_of_birth

created_at

updated_at

Never use spaces or camelCase.

---

## Primary Keys

Every table must contain:

id BIGINT AUTO_INCREMENT PRIMARY KEY

---

## Foreign Keys

Use table name without "s".

Examples:

hospital_id

department_id

doctor_id

patient_id

appointment_id

user_id

role_id

---

# Common Columns

Every table must include:

id

created_at

updated_at

created_by

updated_by

is_active

is_deleted

---

# Data Types

ID → BIGINT

Name → VARCHAR(150)

Email → VARCHAR(255)

Phone → VARCHAR(20)

Description → TEXT

Date → DATE

Date Time → DATETIME

Amount → DECIMAL(12,2)

Boolean → TINYINT(1)

JSON → JSON

---

# Default Values

is_active = 1

is_deleted = 0

created_at = CURRENT_TIMESTAMP

updated_at = CURRENT_TIMESTAMP

---

# Audit Strategy

Every important action must be logged.

Examples:

Login

Logout

Insert

Update

Delete

Export

Print

Audit logs must include:

User

Module

Action

IP Address

Browser

Created Date

---

# Soft Delete Policy

Records should never be permanently deleted.

Use:

is_deleted = 1

instead of DELETE statements.

---

# Index Strategy

Create indexes for:

email

phone

hospital_id

doctor_id

patient_id

appointment_date

department_id

created_at

---

# Constraints

Email must be unique.

Username must be unique.

Hospital code must be unique.

Department code must be unique.

Doctor registration number must be unique.

Patient UHID must be unique.

Invoice number must be unique.

---

# Security Standards

Passwords must never be stored as plain text.

Use bcrypt hashing.

Never store OTPs permanently.

JWT Refresh Tokens must be encrypted.

Always validate foreign keys.

---

# Backup Strategy

Daily Backup

Weekly Backup

Monthly Backup

Yearly Archive

---

# Migration Policy

Every database change must be version controlled.

Never modify production tables directly.

Use migration scripts.

---

# Coding Standards

Use meaningful table names.

Avoid duplicate data.

Normalize up to Third Normal Form (3NF).

Use foreign keys for relationships.

Avoid NULL wherever possible.

Keep tables modular.

---

# Future Scalability

Support multi-hospital architecture.

Support multi-branch hospitals.

Support cloud deployment.

Support horizontal scaling.

Support millions of records.

---

# Document Owner

Project: MediFlow HMS

Version: 1.0

Status: Approved
 