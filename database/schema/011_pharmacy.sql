/*
=========================================================
Project  : MediFlow HMS
Module   : Pharmacy Management
File     : 011_pharmacy.sql
Version  : 1.0
=========================================================
*/

USE mediflow_hms;
-- =====================================================
-- Table : medicine_categories
-- =====================================================

CREATE TABLE medicine_categories (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    category_name VARCHAR(150) NOT NULL,

    category_code VARCHAR(50) NOT NULL,

    description TEXT,

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    UNIQUE KEY uk_category(category_code)

);
CREATE TABLE medicine_brands (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    brand_name VARCHAR(150) NOT NULL,

    manufacturer_name VARCHAR(255),

    manufacturer_code VARCHAR(50),

    country VARCHAR(100),

    website VARCHAR(255),

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);
CREATE TABLE medicines (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    medicine_code VARCHAR(50) NOT NULL,

    medicine_name VARCHAR(255) NOT NULL,

    generic_name VARCHAR(255),

    category_id BIGINT NOT NULL,

    brand_id BIGINT,

    strength VARCHAR(100),

    dosage_form ENUM(
        'TABLET',
        'CAPSULE',
        'SYRUP',
        'INJECTION',
        'DROPS',
        'CREAM',
        'OINTMENT',
        'POWDER',
        'OTHER'
    ),

    unit VARCHAR(50),

    hsn_code VARCHAR(50),

    gst_percentage DECIMAL(5,2),

    reorder_level INT DEFAULT 10,

    minimum_stock INT DEFAULT 0,

    maximum_stock INT DEFAULT 0,

    description TEXT,

    prescription_required TINYINT(1) DEFAULT 1,

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_medicine_category
    FOREIGN KEY(category_id)
    REFERENCES medicine_categories(id),

    CONSTRAINT fk_medicine_brand
    FOREIGN KEY(brand_id)
    REFERENCES medicine_brands(id),

    UNIQUE KEY uk_medicine(medicine_code)

);
CREATE TABLE medicine_batches (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    medicine_id BIGINT NOT NULL,

    batch_number VARCHAR(100) NOT NULL,

    manufacture_date DATE,

    expiry_date DATE,

    purchase_price DECIMAL(12,2),

    selling_price DECIMAL(12,2),

    mrp DECIMAL(12,2),

    available_quantity INT DEFAULT 0,

    warehouse_location VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_batch_medicine
    FOREIGN KEY(medicine_id)
    REFERENCES medicines(id),

    UNIQUE KEY uk_batch(batch_number)

);
CREATE TABLE medicine_stock (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    medicine_id BIGINT NOT NULL,

    batch_id BIGINT NOT NULL,

    current_stock INT DEFAULT 0,

    reserved_stock INT DEFAULT 0,

    damaged_stock INT DEFAULT 0,

    expired_stock INT DEFAULT 0,

    stock_status ENUM(
        'AVAILABLE',
        'LOW_STOCK',
        'OUT_OF_STOCK'
    ) DEFAULT 'AVAILABLE',

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_stock_medicine
    FOREIGN KEY(medicine_id)
    REFERENCES medicines(id),

    CONSTRAINT fk_stock_batch
    FOREIGN KEY(batch_id)
    REFERENCES medicine_batches(id)

);
CREATE TABLE medicine_stock_transactions (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    medicine_id BIGINT NOT NULL,

    batch_id BIGINT,

    transaction_type ENUM(
        'PURCHASE',
        'SALE',
        'RETURN',
        'TRANSFER',
        'ADJUSTMENT',
        'EXPIRED'
    ),

    quantity INT,

    balance_quantity INT,

    reference_type VARCHAR(100),

    reference_id BIGINT,

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_stock_txn_medicine
    FOREIGN KEY(medicine_id)
    REFERENCES medicines(id)

);