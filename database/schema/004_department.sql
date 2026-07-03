/*
=========================================================
Project  : MediFlow HMS
Module   : Department Management
File     : 004_department.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table: departments
-- =====================================================

CREATE TABLE departments (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    department_name VARCHAR(150) NOT NULL,

    department_code VARCHAR(50) NOT NULL,

    description TEXT,

    consultation_fee DECIMAL(10,2) DEFAULT 0.00,

    location VARCHAR(150),

    phone VARCHAR(20),

    email VARCHAR(255),

    display_order INT DEFAULT 1,

    icon VARCHAR(255),

    color_code VARCHAR(20),

    status ENUM('ACTIVE','INACTIVE')
        DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_department_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_department_branch
        FOREIGN KEY (branch_id)
        REFERENCES hospital_branches(id)
        ON DELETE CASCADE,

    UNIQUE KEY uk_department
        (hospital_id, branch_id, department_code),

    INDEX idx_department_name (department_name)

);
-- =====================================================
-- Table: department_services
-- =====================================================

CREATE TABLE department_services (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    department_id BIGINT NOT NULL,

    service_name VARCHAR(200) NOT NULL,

    service_code VARCHAR(100) NOT NULL,

    description TEXT,

    duration_minutes INT DEFAULT 15,

    service_fee DECIMAL(10,2) DEFAULT 0.00,

    status ENUM('ACTIVE','INACTIVE')
        DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_service_department
        FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE CASCADE,

    UNIQUE KEY uk_service
        (department_id, service_code)

);
-- =====================================================
-- Table: department_heads
-- =====================================================

CREATE TABLE department_heads (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    department_id BIGINT NOT NULL,

    doctor_id BIGINT NULL,

    employee_id BIGINT NULL,

    start_date DATE NOT NULL,

    end_date DATE,

    remarks TEXT,

    status ENUM('ACTIVE','INACTIVE')
        DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_head_department
        FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE CASCADE

);
-- =====================================================
-- Table: department_rooms
-- =====================================================

CREATE TABLE department_rooms (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    department_id BIGINT NOT NULL,

    room_number VARCHAR(50) NOT NULL,

    room_name VARCHAR(150),

    floor_no VARCHAR(50),

    room_type ENUM(
        'CONSULTATION',
        'PROCEDURE',
        'OPERATION',
        'LAB',
        'OTHER'
    ) DEFAULT 'CONSULTATION',

    capacity INT DEFAULT 1,

    status ENUM('AVAILABLE','MAINTENANCE','IN_USE')
        DEFAULT 'AVAILABLE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_room_department
        FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE CASCADE,

    UNIQUE KEY uk_department_room
        (department_id, room_number)

);