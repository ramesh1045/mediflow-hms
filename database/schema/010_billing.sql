/*
=========================================================
Project  : MediFlow HMS
Module   : Billing Management
File     : 010_billing.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table: invoices
-- =====================================================

CREATE TABLE invoices (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    invoice_number VARCHAR(50) NOT NULL,

    hospital_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    patient_id BIGINT NOT NULL,

    admission_id BIGINT NULL,

    appointment_id BIGINT NULL,

    invoice_type ENUM(
        'OPD',
        'IPD',
        'LAB',
        'RADIOLOGY',
        'PHARMACY',
        'GENERAL'
    ) DEFAULT 'GENERAL',

    invoice_date DATETIME NOT NULL,

    subtotal DECIMAL(12,2) DEFAULT 0,

    discount_amount DECIMAL(12,2) DEFAULT 0,

    tax_amount DECIMAL(12,2) DEFAULT 0,

    total_amount DECIMAL(12,2) NOT NULL,

    paid_amount DECIMAL(12,2) DEFAULT 0,

    balance_amount DECIMAL(12,2) DEFAULT 0,

    invoice_status ENUM(
        'DRAFT',
        'UNPAID',
        'PARTIAL',
        'PAID',
        'CANCELLED'
    ) DEFAULT 'UNPAID',

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_invoice_hospital
        FOREIGN KEY(hospital_id)
        REFERENCES hospitals(id),

    CONSTRAINT fk_invoice_branch
        FOREIGN KEY(branch_id)
        REFERENCES hospital_branches(id),

    CONSTRAINT fk_invoice_patient
        FOREIGN KEY(patient_id)
        REFERENCES patients(id),

    CONSTRAINT fk_invoice_admission
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id),

    CONSTRAINT fk_invoice_appointment
        FOREIGN KEY(appointment_id)
        REFERENCES appointments(id),

    UNIQUE KEY uk_invoice(invoice_number)

);
CREATE TABLE invoice_items (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    invoice_id BIGINT NOT NULL,

    item_code VARCHAR(100),

    item_name VARCHAR(255),

    category VARCHAR(100),

    quantity DECIMAL(10,2),

    unit_price DECIMAL(12,2),

    discount DECIMAL(12,2),

    tax DECIMAL(12,2),

    total DECIMAL(12,2),

    remarks TEXT,

    CONSTRAINT fk_invoice_item
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id)
        ON DELETE CASCADE

);
CREATE TABLE payments (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    invoice_id BIGINT NOT NULL,

    receipt_number VARCHAR(50),

    payment_date DATETIME,

    payment_method_id BIGINT,

    paid_amount DECIMAL(12,2),

    transaction_reference VARCHAR(255),

    payment_status ENUM(
        'SUCCESS',
        'PENDING',
        'FAILED',
        'REFUNDED'
    ) DEFAULT 'SUCCESS',

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payment_invoice
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id)

);
CREATE TABLE payment_methods (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    method_name VARCHAR(100),

    method_code VARCHAR(50),

    description TEXT,

    is_online TINYINT(1) DEFAULT 0,

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);
CREATE TABLE payment_refunds (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    payment_id BIGINT NOT NULL,

    refund_amount DECIMAL(12,2),

    refund_reason TEXT,

    refund_date DATETIME,

    refund_status ENUM(
        'PENDING',
        'APPROVED',
        'COMPLETED',
        'REJECTED'
    ) DEFAULT 'PENDING',

    approved_by BIGINT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_refund_payment
        FOREIGN KEY(payment_id)
        REFERENCES payments(id)

);
CREATE TABLE insurance_claims (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    invoice_id BIGINT NOT NULL,

    patient_id BIGINT NOT NULL,

    insurance_company VARCHAR(255),

    policy_number VARCHAR(100),

    claim_number VARCHAR(100),

    claim_amount DECIMAL(12,2),

    approved_amount DECIMAL(12,2),

    claim_status ENUM(
        'SUBMITTED',
        'PROCESSING',
        'APPROVED',
        'REJECTED',
        'SETTLED'
    ) DEFAULT 'SUBMITTED',

    submitted_date DATE,

    settled_date DATE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_claim_invoice
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id),

    CONSTRAINT fk_claim_patient
        FOREIGN KEY(patient_id)
        REFERENCES patients(id)

);
CREATE TABLE insurance_claim_items (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    claim_id BIGINT NOT NULL,

    invoice_item_id BIGINT NOT NULL,

    approved_amount DECIMAL(12,2),

    remarks TEXT,

    CONSTRAINT fk_claim_item
        FOREIGN KEY(claim_id)
        REFERENCES insurance_claims(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_claim_invoice_item
        FOREIGN KEY(invoice_item_id)
        REFERENCES invoice_items(id)

);
-- =====================================================
-- Table: patient_wallet
-- =====================================================

CREATE TABLE patient_wallet (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    wallet_number VARCHAR(50) NOT NULL,

    current_balance DECIMAL(12,2) DEFAULT 0.00,

    minimum_balance DECIMAL(12,2) DEFAULT 0.00,

    wallet_status ENUM(
        'ACTIVE',
        'INACTIVE',
        'BLOCKED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_wallet_patient
        FOREIGN KEY(patient_id)
        REFERENCES patients(id),

    UNIQUE KEY uk_wallet_number(wallet_number)

);
-- =====================================================
-- Table: wallet_transactions
-- =====================================================

CREATE TABLE wallet_transactions (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    wallet_id BIGINT NOT NULL,

    transaction_number VARCHAR(50) NOT NULL,

    transaction_type ENUM(
        'CREDIT',
        'DEBIT',
        'REFUND',
        'ADJUSTMENT'
    ) NOT NULL,

    amount DECIMAL(12,2) NOT NULL,

    reference_type VARCHAR(100),

    reference_id BIGINT,

    remarks TEXT,

    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    created_by BIGINT,

    CONSTRAINT fk_wallet_transaction
        FOREIGN KEY(wallet_id)
        REFERENCES patient_wallet(id)
        ON DELETE CASCADE,

    UNIQUE KEY uk_wallet_transaction(transaction_number)

);
-- =====================================================
-- Table: billing_discounts
-- =====================================================

CREATE TABLE billing_discounts (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    invoice_id BIGINT NOT NULL,

    discount_name VARCHAR(150),

    discount_type ENUM(
        'PERCENTAGE',
        'FIXED'
    ) DEFAULT 'FIXED',

    discount_value DECIMAL(10,2),

    discount_amount DECIMAL(12,2),

    approved_by BIGINT,

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_discount_invoice
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id)
        ON DELETE CASCADE

);
-- =====================================================
-- Table: tax_configuration
-- =====================================================

CREATE TABLE tax_configuration (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    tax_name VARCHAR(100),

    tax_code VARCHAR(50),

    tax_percentage DECIMAL(5,2),

    applicable_module VARCHAR(100),

    effective_from DATE,

    effective_to DATE,

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);
-- =====================================================
-- Table: billing_audit_logs
-- =====================================================

CREATE TABLE billing_audit_logs (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    invoice_id BIGINT,

    action_type VARCHAR(100),

    old_value JSON,

    new_value JSON,

    performed_by BIGINT,

    ip_address VARCHAR(100),

    user_agent TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_invoice
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id)
        ON DELETE SET NULL

);
-- =====================================================
-- Table: credit_notes
-- =====================================================

CREATE TABLE credit_notes (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    credit_note_number VARCHAR(50) NOT NULL,

    invoice_id BIGINT NOT NULL,

    credit_amount DECIMAL(12,2) NOT NULL,

    reason TEXT,

    issued_date DATE,

    status ENUM(
        'OPEN',
        'UTILIZED',
        'CANCELLED'
    ) DEFAULT 'OPEN',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_credit_invoice
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id),

    UNIQUE KEY uk_credit_note(credit_note_number)

);
-- =====================================================
-- Table: debit_notes
-- =====================================================

CREATE TABLE debit_notes (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    debit_note_number VARCHAR(50) NOT NULL,

    invoice_id BIGINT NOT NULL,

    debit_amount DECIMAL(12,2) NOT NULL,

    reason TEXT,

    issued_date DATE,

    status ENUM(
        'OPEN',
        'PAID',
        'CANCELLED'
    ) DEFAULT 'OPEN',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_debit_invoice
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id),

    UNIQUE KEY uk_debit_note(debit_note_number)

);
-- =====================================================
-- Table: payment_reconciliation
-- =====================================================

CREATE TABLE payment_reconciliation (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    payment_id BIGINT NOT NULL,

    bank_reference VARCHAR(255),

    gateway_reference VARCHAR(255),

    reconciliation_date DATE,

    reconciliation_status ENUM(
        'PENDING',
        'MATCHED',
        'MISMATCH',
        'FAILED'
    ) DEFAULT 'PENDING',

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_reconciliation_payment
        FOREIGN KEY(payment_id)
        REFERENCES payments(id)

);