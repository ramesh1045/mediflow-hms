/*
=========================================================
Project  : MediFlow HMS
Module   : Appointment Management
File     : 007_appointment.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table: appointments
-- =====================================================

CREATE TABLE appointments (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    appointment_number VARCHAR(30) NOT NULL,

    hospital_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    patient_id BIGINT NOT NULL,

    doctor_id BIGINT NOT NULL,

    department_id BIGINT NOT NULL,

    appointment_date DATE NOT NULL,

    appointment_time TIME NOT NULL,

    appointment_type ENUM(
        'NEW',
        'FOLLOWUP',
        'ONLINE',
        'EMERGENCY',
        'WALK_IN'
    ) DEFAULT 'NEW',

    priority ENUM(
        'LOW',
        'NORMAL',
        'HIGH',
        'URGENT'
    ) DEFAULT 'NORMAL',

    token_number INT,

    reason_for_visit TEXT,

    remarks TEXT,

    status ENUM(
        'BOOKED',
        'CHECKED_IN',
        'IN_CONSULTATION',
        'COMPLETED',
        'CANCELLED',
        'NO_SHOW'
    ) DEFAULT 'BOOKED',

    booked_by BIGINT,

    booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    created_by BIGINT,

    updated_by BIGINT,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_app_hospital
    FOREIGN KEY(hospital_id)
    REFERENCES hospitals(id),

    CONSTRAINT fk_app_branch
    FOREIGN KEY(branch_id)
    REFERENCES hospital_branches(id),

    CONSTRAINT fk_app_patient
    FOREIGN KEY(patient_id)
    REFERENCES patients(id),

    CONSTRAINT fk_app_doctor
    FOREIGN KEY(doctor_id)
    REFERENCES doctors(id),

    CONSTRAINT fk_app_department
    FOREIGN KEY(department_id)
    REFERENCES departments(id),

    UNIQUE KEY uk_appointment_no(appointment_number),

    INDEX idx_appointment_date(appointment_date),

    INDEX idx_doctor_date(doctor_id,appointment_date),

    INDEX idx_patient(patient_id)

);
CREATE TABLE appointment_slots (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    doctor_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    appointment_date DATE NOT NULL,

    slot_start TIME NOT NULL,

    slot_end TIME NOT NULL,

    slot_duration INT DEFAULT 15,

    max_patients INT DEFAULT 1,

    booked_patients INT DEFAULT 0,

    status ENUM(
        'AVAILABLE',
        'BOOKED',
        'BLOCKED'
    ) DEFAULT 'AVAILABLE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_slot_doctor
    FOREIGN KEY(doctor_id)
    REFERENCES doctors(id),

    CONSTRAINT fk_slot_branch
    FOREIGN KEY(branch_id)
    REFERENCES hospital_branches(id)

);
CREATE TABLE appointment_status_history (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    appointment_id BIGINT NOT NULL,

    old_status VARCHAR(50),

    new_status VARCHAR(50),

    changed_by BIGINT,

    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    remarks TEXT,

    CONSTRAINT fk_status_appointment
    FOREIGN KEY(appointment_id)
    REFERENCES appointments(id)
    ON DELETE CASCADE

);
CREATE TABLE appointment_reschedules (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    appointment_id BIGINT NOT NULL,

    old_date DATE,

    old_time TIME,

    new_date DATE,

    new_time TIME,

    reason TEXT,

    rescheduled_by BIGINT,

    rescheduled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_reschedule
    FOREIGN KEY(appointment_id)
    REFERENCES appointments(id)
    ON DELETE CASCADE

);
CREATE TABLE appointment_cancellations (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    appointment_id BIGINT NOT NULL,

    cancelled_by BIGINT,

    cancellation_reason TEXT,

    refund_required TINYINT(1) DEFAULT 0,

    cancelled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_cancel_appointment
    FOREIGN KEY(appointment_id)
    REFERENCES appointments(id)
    ON DELETE CASCADE

);
CREATE TABLE appointment_checkins (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    appointment_id BIGINT NOT NULL,

    checkin_time DATETIME,

    token_number INT,

    checked_in_by BIGINT,

    waiting_minutes INT,

    remarks TEXT,

    CONSTRAINT fk_checkin_appointment
    FOREIGN KEY(appointment_id)
    REFERENCES appointments(id)
    ON DELETE CASCADE

);
CREATE TABLE appointment_notifications (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    appointment_id BIGINT NOT NULL,

    notification_type ENUM(
        'SMS',
        'EMAIL',
        'WHATSAPP'
    ),

    recipient VARCHAR(255),

    message TEXT,

    sent_at DATETIME,

    delivery_status ENUM(
        'PENDING',
        'SENT',
        'FAILED'
    ) DEFAULT 'PENDING',

    CONSTRAINT fk_notification_appointment
    FOREIGN KEY(appointment_id)
    REFERENCES appointments(id)
    ON DELETE CASCADE

);
CREATE TABLE appointment_queue (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    appointment_id BIGINT NOT NULL,

    doctor_id BIGINT NOT NULL,

    queue_number INT,

    current_position INT,

    estimated_wait_minutes INT,

    queue_status ENUM(
        'WAITING',
        'CALLED',
        'COMPLETED',
        'SKIPPED'
    ) DEFAULT 'WAITING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_queue_appointment
    FOREIGN KEY(appointment_id)
    REFERENCES appointments(id),

    CONSTRAINT fk_queue_doctor
    FOREIGN KEY(doctor_id)
    REFERENCES doctors(id)

);
