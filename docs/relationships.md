# MediFlow HMS - Database Relationships

## Version

1.0

---

# Relationship Overview

This document defines all relationships between the database tables used in MediFlow HMS.

---

# Hospital Relationships

## hospitals

One Hospital has many:

* hospital_branches
* departments
* doctors
* patients
* appointments
* employees
* users
* invoices

---

# Department Relationships

## departments

Belongs To:

* hospitals

Has Many:

* doctors
* services

---

# Doctor Relationships

## doctors

Belongs To:

* hospitals
* departments

Has Many:

* doctor_schedules
* doctor_documents
* doctor_leaves
* appointments
* prescriptions

---

# Patient Relationships

## patients

Belongs To:

* hospitals

Has Many:

* appointments
* prescriptions
* invoices
* patient_documents
* patient_allergies
* patient_medical_history
* lab_orders
* radiology_orders

---

# Appointment Relationships

## appointments

Belongs To:

* hospitals
* doctors
* patients
* departments

Has One:

* invoice

Has Many:

* appointment_notes
* appointment_documents

---

# Billing Relationships

## invoices

Belongs To:

* patients
* appointments

Has Many:

* invoice_items
* payments

---

# Pharmacy Relationships

## pharmacy_sales

Belongs To:

* patients
* doctors

Has Many:

* pharmacy_sale_items

---

# Laboratory Relationships

## lab_orders

Belongs To:

* patients
* doctors

Has One:

* lab_reports

---

# Radiology Relationships

## radiology_orders

Belongs To:

* patients
* doctors

Has One:

* radiology_reports

---

# Employee Relationships

## employees

Belongs To:

* hospitals
* departments

Has Many:

* attendance
* leave_requests
* payroll

---

# User Relationships

## users

Has Many:

* login_history
* notifications
* audit_logs

Belongs To Many:

* roles

---

# Role Relationships

## roles

Belongs To Many:

* users

Has Many:

* permissions

---

# Notification Relationships

## notifications

Belongs To:

* users

---

# Audit Relationships

## audit_logs

Belongs To:

* users

---

# Relationship Types

## One-to-One (1:1)

* Appointment → Invoice
* Lab Order → Lab Report
* Radiology Order → Radiology Report

---

## One-to-Many (1:N)

* Hospital → Departments
* Hospital → Doctors
* Hospital → Patients
* Department → Doctors
* Doctor → Appointments
* Patient → Appointments
* Patient → Invoices
* Doctor → Schedules

---

## Many-to-Many (N:N)

* Users ↔ Roles
* Roles ↔ Permissions
* Doctors ↔ Specializations

---

# Foreign Key Summary

hospital_id

department_id

doctor_id

patient_id

appointment_id

invoice_id

user_id

role_id

permission_id

employee_id

---

# Database Flow

Hospital

↓

Department

↓

Doctor

↓

Appointment

↓

Patient

↓

Billing

↓

Pharmacy

↓

Laboratory

↓

Reports

---

# Notes

* Every relationship must use foreign key constraints.
* Cascade updates should be enabled where applicable.
* Soft delete must be used instead of permanent delete.
* All tables must include audit fields.
