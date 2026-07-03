/*
=========================================================
Project  : MediFlow HMS
Module   : OPD Management
File     : 008_opd.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table: opd_visits
-- =====================================================

CREATE TABLE opd_visits (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    visit_number VARCHAR(30) NOT NULL,

    appointment_id BIGINT NOT NULL,

    patient_id BIGINT NOT NULL,

    doctor_id BIGINT NOT NULL,

    department_id BIGINT NOT NULL,

    visit_date DATETIME NOT NULL,

    chief_complaint TEXT,

    present_illness TEXT,

    examination_notes TEXT,

    diagnosis_summary TEXT,

    treatment_plan TEXT,

    next_followup_date DATE,

    visit_status ENUM(
        'OPEN',
        'COMPLETED',
        'REFERRED',
        'ADMITTED',
        'CANCELLED'
    ) DEFAULT 'OPEN',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_opd_visit_appointment
    FOREIGN KEY (appointment_id)
    REFERENCES appointments(id),

    CONSTRAINT fk_opd_visit_patient
    FOREIGN KEY (patient_id)
    REFERENCES patients(id),

    CONSTRAINT fk_opd_visit_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id),

    CONSTRAINT fk_opd_visit_department
    FOREIGN KEY (department_id)
    REFERENCES departments(id),

    UNIQUE KEY uk_visit_number (visit_number)

);
CREATE TABLE opd_diagnosis (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NOT NULL,

    diagnosis_code VARCHAR(30),

    diagnosis_name VARCHAR(255),

    diagnosis_type ENUM(
        'PRIMARY',
        'SECONDARY',
        'PROVISIONAL'
    ) DEFAULT 'PRIMARY',

    icd10_code VARCHAR(20),

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_opd_diagnosis
    FOREIGN KEY(opd_visit_id)
    REFERENCES opd_visits(id)
    ON DELETE CASCADE

);
CREATE TABLE opd_prescriptions (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NOT NULL,

    medicine_name VARCHAR(255) NOT NULL,

    dosage VARCHAR(100),

    frequency VARCHAR(100),

    duration VARCHAR(100),

    quantity INT,

    instructions TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_opd_prescription
    FOREIGN KEY(opd_visit_id)
    REFERENCES opd_visits(id)
    ON DELETE CASCADE

);
CREATE TABLE opd_procedures (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NOT NULL,

    procedure_code VARCHAR(50),

    procedure_name VARCHAR(255),

    procedure_date DATETIME,

    procedure_fee DECIMAL(10,2),

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_opd_procedure
    FOREIGN KEY(opd_visit_id)
    REFERENCES opd_visits(id)
    ON DELETE CASCADE

);
CREATE TABLE opd_notes (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NOT NULL,

    note_type ENUM(
        'CLINICAL',
        'NURSING',
        'GENERAL'
    ) DEFAULT 'CLINICAL',

    notes TEXT,

    created_by BIGINT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_opd_notes
    FOREIGN KEY(opd_visit_id)
    REFERENCES opd_visits(id)
    ON DELETE CASCADE

);
CREATE TABLE opd_followups (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NOT NULL,

    followup_date DATE,

    followup_reason TEXT,

    status ENUM(
        'SCHEDULED',
        'COMPLETED',
        'MISSED'
    ) DEFAULT 'SCHEDULED',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_opd_followup
    FOREIGN KEY(opd_visit_id)
    REFERENCES opd_visits(id)
    ON DELETE CASCADE

);
CREATE TABLE opd_referrals (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NOT NULL,

    referred_department VARCHAR(200),

    referred_doctor VARCHAR(200),

    referral_reason TEXT,

    referral_date DATE,

    status ENUM(
        'PENDING',
        'ACCEPTED',
        'COMPLETED'
    ) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_opd_referral
    FOREIGN KEY(opd_visit_id)
    REFERENCES opd_visits(id)
    ON DELETE CASCADE

);
CREATE TABLE opd_documents (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NOT NULL,

    document_name VARCHAR(255),

    document_type VARCHAR(100),

    file_path VARCHAR(500),

    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    uploaded_by BIGINT,

    CONSTRAINT fk_opd_document
    FOREIGN KEY(opd_visit_id)
    REFERENCES opd_visits(id)
    ON DELETE CASCADE

);