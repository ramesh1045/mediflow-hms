/*
=========================================================
Project  : MediFlow HMS
Module   : Patient Management
File     : 006_patient.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table: patients
-- =====================================================

CREATE TABLE patients (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    patient_code VARCHAR(50) NOT NULL,

    title ENUM('Mr.','Mrs.','Ms.','Master','Baby') DEFAULT 'Mr.',

    first_name VARCHAR(100) NOT NULL,

    middle_name VARCHAR(100),

    last_name VARCHAR(100),

    gender ENUM('MALE','FEMALE','OTHER') NOT NULL,

    date_of_birth DATE,

    age INT,

    blood_group ENUM(
        'A+','A-','B+','B-',
        'AB+','AB-','O+','O-'
    ),

    marital_status ENUM(
        'SINGLE',
        'MARRIED',
        'DIVORCED',
        'WIDOW'
    ),

    aadhaar_number VARCHAR(20),

    passport_number VARCHAR(30),

    occupation VARCHAR(150),

    nationality VARCHAR(100),

    religion VARCHAR(100),

    email VARCHAR(255),

    mobile VARCHAR(20) NOT NULL,

    alternate_mobile VARCHAR(20),

    profile_photo VARCHAR(500),

    remarks TEXT,

    status ENUM(
        'ACTIVE',
        'INACTIVE',
        'DECEASED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_patient_hospital
    FOREIGN KEY (hospital_id)
    REFERENCES hospitals(id),

    CONSTRAINT fk_patient_branch
    FOREIGN KEY (branch_id)
    REFERENCES hospital_branches(id),

    UNIQUE KEY uk_patient_code(patient_code),

    INDEX idx_patient_name(first_name,last_name),

    INDEX idx_patient_mobile(mobile)

);
CREATE TABLE patient_addresses (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    address_type ENUM(
        'PERMANENT',
        'CURRENT'
    ) DEFAULT 'CURRENT',

    address_line1 VARCHAR(255),

    address_line2 VARCHAR(255),

    city VARCHAR(100),

    district VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(100),

    postal_code VARCHAR(20),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_patient_address
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
CREATE TABLE patient_contacts (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    contact_name VARCHAR(150),

    relationship VARCHAR(100),

    mobile VARCHAR(20),

    email VARCHAR(255),

    is_primary TINYINT(1) DEFAULT 0,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_patient_contact
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
CREATE TABLE patient_documents (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    document_name VARCHAR(200),

    document_type VARCHAR(100),

    file_name VARCHAR(255),

    file_path VARCHAR(500),

    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    uploaded_by BIGINT,

    CONSTRAINT fk_patient_document
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: patient_allergies
-- =====================================================

CREATE TABLE patient_allergies (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    allergy_name VARCHAR(200) NOT NULL,

    allergy_type ENUM(
        'MEDICINE',
        'FOOD',
        'DUST',
        'CHEMICAL',
        'OTHER'
    ) DEFAULT 'OTHER',

    severity ENUM(
        'LOW',
        'MEDIUM',
        'HIGH'
    ) DEFAULT 'LOW',

    reaction TEXT,

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_patient_allergy
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: patient_medical_history
-- =====================================================

CREATE TABLE patient_medical_history (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    disease_name VARCHAR(255),

    diagnosis_date DATE,

    treatment TEXT,

    doctor_name VARCHAR(150),

    hospital_name VARCHAR(255),

    surgery_details TEXT,

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_patient_medical
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: patient_family_history
-- =====================================================

CREATE TABLE patient_family_history (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    relationship VARCHAR(100),

    disease_name VARCHAR(255),

    hereditary TINYINT(1) DEFAULT 0,

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_family_patient
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: patient_insurance
-- =====================================================

CREATE TABLE patient_insurance (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    insurance_company VARCHAR(255),

    policy_number VARCHAR(100),

    policy_holder_name VARCHAR(200),

    relationship VARCHAR(100),

    coverage_amount DECIMAL(12,2),

    valid_from DATE,

    valid_to DATE,

    tpa_name VARCHAR(255),

    status ENUM(
        'ACTIVE',
        'EXPIRED',
        'CANCELLED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_patient_insurance
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: patient_vitals
-- =====================================================

CREATE TABLE patient_vitals (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    height DECIMAL(5,2),

    weight DECIMAL(5,2),

    bmi DECIMAL(5,2),

    temperature DECIMAL(5,2),

    pulse_rate INT,

    respiratory_rate INT,

    oxygen_saturation DECIMAL(5,2),

    systolic_bp INT,

    diastolic_bp INT,

    blood_sugar DECIMAL(6,2),

    recorded_at DATETIME,

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_patient_vitals
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: patient_visits
-- =====================================================

CREATE TABLE patient_visits (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    doctor_id BIGINT NOT NULL,

    department_id BIGINT NOT NULL,

    visit_date DATETIME NOT NULL,

    visit_type ENUM(
        'NEW',
        'FOLLOWUP',
        'EMERGENCY'
    ) DEFAULT 'NEW',

    chief_complaint TEXT,

    diagnosis TEXT,

    prescription TEXT,

    notes TEXT,

    status ENUM(
        'OPEN',
        'COMPLETED',
        'CANCELLED'
    ) DEFAULT 'OPEN',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_visit_patient
    FOREIGN KEY(patient_id)
    REFERENCES patients(id),

    CONSTRAINT fk_visit_doctor
    FOREIGN KEY(doctor_id)
    REFERENCES doctors(id),

    CONSTRAINT fk_visit_department
    FOREIGN KEY(department_id)
    REFERENCES departments(id)

);
CREATE TABLE patient_emergency_contacts (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    contact_name VARCHAR(150),

    relationship VARCHAR(100),

    mobile VARCHAR(20),

    alternate_mobile VARCHAR(20),

    address VARCHAR(255),

    is_primary TINYINT(1) DEFAULT 1,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_patient_emergency
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
CREATE TABLE patient_consents (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    patient_id BIGINT NOT NULL,

    consent_type VARCHAR(200),

    consent_date DATETIME,

    document_path VARCHAR(500),

    signed_by VARCHAR(200),

    witness_name VARCHAR(200),

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_patient_consent
    FOREIGN KEY(patient_id)
    REFERENCES patients(id)
    ON DELETE CASCADE

);
