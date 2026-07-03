/*
=========================================================
Project  : MediFlow HMS
Module   : Doctor Management
File     : 005_doctor.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table: doctors
-- =====================================================

CREATE TABLE doctors (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    department_id BIGINT NOT NULL,

    employee_id BIGINT NULL,

    doctor_code VARCHAR(50) NOT NULL,

    title ENUM('Dr.','Prof.','Mr.','Mrs.','Ms.') DEFAULT 'Dr.',

    first_name VARCHAR(100) NOT NULL,

    last_name VARCHAR(100),

    gender ENUM('MALE','FEMALE','OTHER'),

    date_of_birth DATE,

    blood_group VARCHAR(10),

    email VARCHAR(255),

    phone VARCHAR(20),

    mobile VARCHAR(20),

    emergency_contact VARCHAR(20),

    qualification VARCHAR(255),

    experience_years INT DEFAULT 0,

    medical_license_no VARCHAR(100),

    consultation_fee DECIMAL(10,2) DEFAULT 0.00,

    followup_fee DECIMAL(10,2) DEFAULT 0.00,

    profile_photo VARCHAR(500),

    signature_image VARCHAR(500),

    biography TEXT,

    joining_date DATE,

    status ENUM('ACTIVE','INACTIVE','ON_LEAVE')
        DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_doctor_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(id),

    CONSTRAINT fk_doctor_branch
        FOREIGN KEY (branch_id)
        REFERENCES hospital_branches(id),

    CONSTRAINT fk_doctor_department
        FOREIGN KEY (department_id)
        REFERENCES departments(id),

    UNIQUE KEY uk_doctor_code (doctor_code),

    UNIQUE KEY uk_medical_license (medical_license_no),

    INDEX idx_doctor_name (first_name,last_name)

);