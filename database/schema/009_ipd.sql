/*
=========================================================
Project  : MediFlow HMS
Module   : Inpatient (IPD) Management
File     : 009_ipd.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table: wards
-- =====================================================

CREATE TABLE wards (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    hospital_id BIGINT NOT NULL,

    branch_id BIGINT NOT NULL,

    ward_name VARCHAR(150) NOT NULL,

    ward_code VARCHAR(50) NOT NULL,

    ward_type ENUM(
        'GENERAL',
        'SEMI_PRIVATE',
        'PRIVATE',
        'ICU',
        'NICU',
        'PICU',
        'EMERGENCY'
    ) DEFAULT 'GENERAL',

    floor_no VARCHAR(50),

    description TEXT,

    status ENUM('ACTIVE','INACTIVE')
    DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    is_active TINYINT(1) DEFAULT 1,

    is_deleted TINYINT(1) DEFAULT 0,

    CONSTRAINT fk_ward_hospital
    FOREIGN KEY(hospital_id)
    REFERENCES hospitals(id),

    CONSTRAINT fk_ward_branch
    FOREIGN KEY(branch_id)
    REFERENCES hospital_branches(id)

);
CREATE TABLE rooms (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    ward_id BIGINT NOT NULL,

    room_number VARCHAR(50) NOT NULL,

    room_name VARCHAR(150),

    room_type ENUM(
        'GENERAL',
        'PRIVATE',
        'DELUXE',
        'SUITE',
        'ICU'
    ),

    floor_no VARCHAR(50),

    capacity INT DEFAULT 1,

    status ENUM(
        'AVAILABLE',
        'OCCUPIED',
        'MAINTENANCE'
    ) DEFAULT 'AVAILABLE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_room_ward
    FOREIGN KEY(ward_id)
    REFERENCES wards(id)

);
CREATE TABLE beds (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    room_id BIGINT NOT NULL,

    bed_number VARCHAR(50) NOT NULL,

    bed_type ENUM(
        'NORMAL',
        'ICU',
        'VENTILATOR'
    ),

    daily_charge DECIMAL(10,2),

    status ENUM(
        'AVAILABLE',
        'OCCUPIED',
        'RESERVED',
        'MAINTENANCE'
    ) DEFAULT 'AVAILABLE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_bed_room
    FOREIGN KEY(room_id)
    REFERENCES rooms(id)

);
CREATE TABLE admissions (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_number VARCHAR(50) NOT NULL,

    patient_id BIGINT NOT NULL,

    doctor_id BIGINT NOT NULL,

    department_id BIGINT NOT NULL,

    ward_id BIGINT NOT NULL,

    room_id BIGINT NOT NULL,

    bed_id BIGINT NOT NULL,

    admission_date DATETIME NOT NULL,

    expected_discharge_date DATE,

    admission_reason TEXT,

    admission_type ENUM(
        'EMERGENCY',
        'PLANNED',
        'TRANSFER'
    ) DEFAULT 'PLANNED',

    status ENUM(
        'ADMITTED',
        'DISCHARGED',
        'TRANSFERRED'
    ) DEFAULT 'ADMITTED',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_admission_patient
    FOREIGN KEY(patient_id)
    REFERENCES patients(id),

    CONSTRAINT fk_admission_doctor
    FOREIGN KEY(doctor_id)
    REFERENCES doctors(id),

    CONSTRAINT fk_admission_department
    FOREIGN KEY(department_id)
    REFERENCES departments(id),

    CONSTRAINT fk_admission_ward
    FOREIGN KEY(ward_id)
    REFERENCES wards(id),

    CONSTRAINT fk_admission_room
    FOREIGN KEY(room_id)
    REFERENCES rooms(id),

    CONSTRAINT fk_admission_bed
    FOREIGN KEY(bed_id)
    REFERENCES beds(id)

);
CREATE TABLE bed_transfers (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    from_bed_id BIGINT,

    to_bed_id BIGINT,

    transfer_date DATETIME,

    transfer_reason TEXT,

    transferred_by BIGINT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transfer_admission
    FOREIGN KEY(admission_id)
    REFERENCES admissions(id)

);
-- =====================================================
-- Table: nursing_notes
-- =====================================================

CREATE TABLE nursing_notes (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    nurse_id BIGINT,

    note_type ENUM(
        'GENERAL',
        'MEDICATION',
        'OBSERVATION',
        'EMERGENCY'
    ) DEFAULT 'GENERAL',

    notes TEXT NOT NULL,

    recorded_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    created_by BIGINT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_nursing_admission
        FOREIGN KEY (admission_id)
        REFERENCES admissions(id)
        ON DELETE CASCADE

);
-- =====================================================
-- Table: inpatient_medications
-- =====================================================

CREATE TABLE inpatient_medications (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    doctor_id BIGINT NOT NULL,

    medicine_name VARCHAR(255) NOT NULL,

    dosage VARCHAR(100),

    route ENUM(
        'ORAL',
        'IV',
        'IM',
        'SC',
        'TOPICAL',
        'OTHER'
    ) DEFAULT 'ORAL',

    frequency VARCHAR(100),

    duration VARCHAR(100),

    quantity INT,

    instructions TEXT,

    start_date DATE,

    end_date DATE,

    status ENUM(
        'ACTIVE',
        'STOPPED',
        'COMPLETED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ip_med_admission
        FOREIGN KEY (admission_id)
        REFERENCES admissions(id),

    CONSTRAINT fk_ip_med_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(id)

);
CREATE TABLE inpatient_procedures (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    doctor_id BIGINT,

    procedure_code VARCHAR(50),

    procedure_name VARCHAR(255),

    procedure_date DATETIME,

    procedure_fee DECIMAL(10,2),

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ip_proc_admission
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id)
        ON DELETE CASCADE

);
CREATE TABLE vital_charts (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    temperature DECIMAL(5,2),

    pulse_rate INT,

    respiratory_rate INT,

    systolic_bp INT,

    diastolic_bp INT,

    oxygen_saturation DECIMAL(5,2),

    blood_sugar DECIMAL(6,2),

    height DECIMAL(5,2),

    weight DECIMAL(5,2),

    bmi DECIMAL(5,2),

    recorded_by BIGINT,

    recorded_at DATETIME,

    remarks TEXT,

    CONSTRAINT fk_vital_admission
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id)
        ON DELETE CASCADE

);
CREATE TABLE clinical_observations (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    observation_type VARCHAR(150),

    observation_value VARCHAR(255),

    normal_range VARCHAR(100),

    interpretation VARCHAR(255),

    remarks TEXT,

    observed_by BIGINT,

    observed_at DATETIME,

    CONSTRAINT fk_observation_admission
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id)
        ON DELETE CASCADE

);
CREATE TABLE diet_orders (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    doctor_id BIGINT,

    diet_type VARCHAR(150),

    meal_plan TEXT,

    allergies TEXT,

    special_instructions TEXT,

    start_date DATE,

    end_date DATE,

    status ENUM(
        'ACTIVE',
        'STOPPED',
        'COMPLETED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_diet_admission
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id)

);
CREATE TABLE discharge_summary (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    discharge_date DATETIME,

    discharge_condition TEXT,

    final_diagnosis TEXT,

    treatment_given TEXT,

    followup_advice TEXT,

    prepared_by BIGINT,

    approved_by BIGINT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_discharge_summary
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id)

);
CREATE TABLE discharge_medications (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    discharge_summary_id BIGINT NOT NULL,

    medicine_name VARCHAR(255),

    dosage VARCHAR(100),

    frequency VARCHAR(100),

    duration VARCHAR(100),

    instructions TEXT,

    CONSTRAINT fk_discharge_medication
        FOREIGN KEY(discharge_summary_id)
        REFERENCES discharge_summary(id)
        ON DELETE CASCADE

);
CREATE TABLE discharge_instructions (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    discharge_summary_id BIGINT NOT NULL,

    instruction_type VARCHAR(150),

    instructions TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_discharge_instruction
        FOREIGN KEY(discharge_summary_id)
        REFERENCES discharge_summary(id)
        ON DELETE CASCADE

);
CREATE TABLE inpatient_documents (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admission_id BIGINT NOT NULL,

    document_name VARCHAR(255),

    document_type VARCHAR(100),

    file_name VARCHAR(255),

    file_path VARCHAR(500),

    file_size BIGINT,

    uploaded_by BIGINT,

    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ip_document
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id)
        ON DELETE CASCADE

);