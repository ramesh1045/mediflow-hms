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
-- =====================================================
-- Table: doctor_specializations
-- =====================================================

CREATE TABLE doctor_specializations (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    specialization_name VARCHAR(150) NOT NULL,

    specialization_code VARCHAR(50),

    experience_years INT DEFAULT 0,

    certification VARCHAR(255),

    remarks TEXT,

    status ENUM('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_specialization_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)
    ON DELETE CASCADE,

    UNIQUE KEY uk_doctor_specialization
    (doctor_id,specialization_name)

);
-- =====================================================
-- Table: doctor_qualifications
-- =====================================================

CREATE TABLE doctor_qualifications (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    degree VARCHAR(150) NOT NULL,

    university VARCHAR(200),

    institution VARCHAR(200),

    completion_year YEAR,

    certificate_number VARCHAR(100),

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_qualification_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: doctor_schedules
-- =====================================================

CREATE TABLE doctor_schedules (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    department_id BIGINT NOT NULL,

    day_of_week ENUM(
        'MONDAY',
        'TUESDAY',
        'WEDNESDAY',
        'THURSDAY',
        'FRIDAY',
        'SATURDAY',
        'SUNDAY'
    ),

    start_time TIME NOT NULL,

    end_time TIME NOT NULL,

    slot_duration INT DEFAULT 15,

    max_patients INT DEFAULT 50,

    status ENUM('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_schedule_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id),

    CONSTRAINT fk_schedule_branch
    FOREIGN KEY (branch_id)
    REFERENCES hospital_branches(id),

    CONSTRAINT fk_schedule_department
    FOREIGN KEY (department_id)
    REFERENCES departments(id)

);
-- =====================================================
-- Table: doctor_availability
-- =====================================================

CREATE TABLE doctor_availability (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    available_date DATE NOT NULL,

    available_from TIME,

    available_to TIME,

    available_slots INT,

    booked_slots INT DEFAULT 0,

    status ENUM(
        'AVAILABLE',
        'FULL',
        'LEAVE',
        'HOLIDAY'
    ) DEFAULT 'AVAILABLE',

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_availability_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)

);
-- =====================================================
-- Table: doctor_leaves
-- =====================================================

CREATE TABLE doctor_leaves (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    leave_type ENUM(
        'CASUAL',
        'SICK',
        'VACATION',
        'EMERGENCY',
        'OTHER'
    ),

    from_date DATE,

    to_date DATE,

    reason TEXT,

    approval_status ENUM(
        'PENDING',
        'APPROVED',
        'REJECTED'
    ) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_leave_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)

);
-- =====================================================
-- Table: doctor_leaves
-- =====================================================

CREATE TABLE doctor_leaves (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    leave_type ENUM(
        'CASUAL',
        'SICK',
        'VACATION',
        'EMERGENCY',
        'OTHER'
    ),

    from_date DATE,

    to_date DATE,

    reason TEXT,

    approval_status ENUM(
        'PENDING',
        'APPROVED',
        'REJECTED'
    ) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_leave_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)

);
-- =====================================================
-- Table: doctor_documents
-- =====================================================

CREATE TABLE doctor_documents (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    document_name VARCHAR(200),

    document_type VARCHAR(100),

    file_name VARCHAR(255),

    file_path VARCHAR(500),

    file_size BIGINT,

    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    uploaded_by BIGINT,

    CONSTRAINT fk_document_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)
    ON DELETE CASCADE

);
-- =====================================================
-- Table: doctor_consultation_fees
-- =====================================================

CREATE TABLE doctor_consultation_fees (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    department_id BIGINT NOT NULL,

    consultation_type ENUM(
        'NEW',
        'FOLLOWUP',
        'ONLINE',
        'EMERGENCY'
    ) DEFAULT 'NEW',

    fee DECIMAL(10,2) NOT NULL,

    effective_from DATE NOT NULL,

    effective_to DATE,

    status ENUM('ACTIVE','INACTIVE')
    DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_fee_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id),

    CONSTRAINT fk_fee_department
    FOREIGN KEY (department_id)
    REFERENCES departments(id)

);
-- =====================================================
-- Table: doctor_experiences
-- =====================================================

CREATE TABLE doctor_experiences (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    hospital_name VARCHAR(255) NOT NULL,

    designation VARCHAR(150),

    department VARCHAR(150),

    employment_type ENUM(
        'FULL_TIME',
        'PART_TIME',
        'VISITING',
        'CONSULTANT'
    ) DEFAULT 'FULL_TIME',

    start_date DATE,

    end_date DATE,

    total_years DECIMAL(4,1),

    city VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(100),

    responsibilities TEXT,

    achievements TEXT,

    status ENUM('ACTIVE','INACTIVE')
    DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_experience_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)
    ON DELETE CASCADE,

    INDEX idx_doctor_experience (doctor_id)

);
-- =====================================================
-- Table: doctor_registrations
-- =====================================================

CREATE TABLE doctor_registrations (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    registration_number VARCHAR(100) NOT NULL,

    registration_council VARCHAR(255) NOT NULL,

    registration_state VARCHAR(100),

    registration_country VARCHAR(100),

    registration_date DATE,

    expiry_date DATE,

    renewal_required TINYINT(1) DEFAULT 0,

    verification_status ENUM(
        'PENDING',
        'VERIFIED',
        'REJECTED'
    ) DEFAULT 'PENDING',

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_registration_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(id)
    ON DELETE CASCADE,

    UNIQUE KEY uk_registration_number
    (registration_number)

);