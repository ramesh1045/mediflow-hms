/*
=========================================================
Project  : MediFlow HMS
Module   : Hospital Management
File     : 003_hospital.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;

-- =====================================================
-- Table: hospitals
-- =====================================================

CREATE TABLE hospitals (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_name VARCHAR(200) NOT NULL,

    hospital_code VARCHAR(50) NOT NULL,

    registration_number VARCHAR(100),

    license_number VARCHAR(100),

    email VARCHAR(255),

    phone VARCHAR(20),

    mobile VARCHAR(20),

    website VARCHAR(255),

    address_line1 VARCHAR(255),

    address_line2 VARCHAR(255),

    city VARCHAR(100),

    district VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(100),

    postal_code VARCHAR(20),

    logo_url VARCHAR(500),

    favicon_url VARCHAR(500),

    subscription_plan VARCHAR(100),

    subscription_start_date DATE,

    subscription_end_date DATE,

    status ENUM('ACTIVE','INACTIVE','SUSPENDED')
        DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT NULL,

    updated_by BIGINT NULL,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    UNIQUE KEY uk_hospital_code (hospital_code),

    UNIQUE KEY uk_registration_number (registration_number)

);
-- =====================================================
-- Table: hospital_branches
-- =====================================================

CREATE TABLE hospital_branches (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_id BIGINT NOT NULL,

    branch_name VARCHAR(200) NOT NULL,

    branch_code VARCHAR(50) NOT NULL,

    email VARCHAR(255),

    phone VARCHAR(20),

    mobile VARCHAR(20),

    address_line1 VARCHAR(255),

    address_line2 VARCHAR(255),

    city VARCHAR(100),

    district VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(100),

    postal_code VARCHAR(20),

    latitude DECIMAL(10,7),

    longitude DECIMAL(10,7),

    is_head_office TINYINT(1) DEFAULT 0,

    status ENUM('ACTIVE','INACTIVE')
        DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_branch_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(id),

    UNIQUE KEY uk_branch_code (branch_code)

);
-- =====================================================
-- Table: hospital_settings
-- =====================================================

CREATE TABLE hospital_settings (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_id BIGINT NOT NULL,

    hospital_timezone VARCHAR(100) DEFAULT 'Asia/Kolkata',

    currency_code VARCHAR(10) DEFAULT 'INR',

    currency_symbol VARCHAR(10) DEFAULT '₹',

    date_format VARCHAR(20) DEFAULT 'dd/MM/yyyy',

    time_format ENUM('12_HOUR','24_HOUR') DEFAULT '12_HOUR',

    language VARCHAR(50) DEFAULT 'English',

    appointment_duration INT DEFAULT 15,

    token_system_enabled TINYINT(1) DEFAULT 1,

    online_appointment_enabled TINYINT(1) DEFAULT 1,

    walk_in_enabled TINYINT(1) DEFAULT 1,

    sms_notification_enabled TINYINT(1) DEFAULT 1,

    email_notification_enabled TINYINT(1) DEFAULT 1,

    whatsapp_notification_enabled TINYINT(1) DEFAULT 0,

    gst_number VARCHAR(50),

    gst_percentage DECIMAL(5,2) DEFAULT 0.00,

    invoice_prefix VARCHAR(20) DEFAULT 'INV',

    receipt_prefix VARCHAR(20) DEFAULT 'REC',

    patient_prefix VARCHAR(20) DEFAULT 'PAT',

    doctor_prefix VARCHAR(20) DEFAULT 'DOC',

    emergency_contact VARCHAR(20),

    support_email VARCHAR(255),

    support_phone VARCHAR(20),

    hospital_start_time TIME DEFAULT '08:00:00',

    hospital_end_time TIME DEFAULT '20:00:00',

    status ENUM('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_hospital_settings_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(id)
        ON DELETE CASCADE,

    UNIQUE KEY uk_hospital_settings (hospital_id)

);
-- =====================================================
-- Table: hospital_holidays
-- =====================================================

CREATE TABLE hospital_holidays (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_id BIGINT NOT NULL,

    branch_id BIGINT NULL,

    holiday_name VARCHAR(200) NOT NULL,

    holiday_type ENUM(
        'PUBLIC',
        'NATIONAL',
        'FESTIVAL',
        'WEEKLY_OFF',
        'SPECIAL'
    ) DEFAULT 'PUBLIC',

    holiday_date DATE NOT NULL,

    is_recurring TINYINT(1) DEFAULT 0,

    description TEXT,

    status ENUM('ACTIVE','INACTIVE')
        DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_holiday_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_holiday_branch
        FOREIGN KEY (branch_id)
        REFERENCES hospital_branches(id)
        ON DELETE SET NULL,

    INDEX idx_holiday_date (holiday_date),

    INDEX idx_branch (branch_id),

    INDEX idx_hospital (hospital_id)

);