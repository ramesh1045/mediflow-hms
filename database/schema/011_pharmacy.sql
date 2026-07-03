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
-- =====================================================
-- Table : medicine_prescriptions
-- =====================================================

CREATE TABLE medicine_prescriptions (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    opd_visit_id BIGINT NULL,

    admission_id BIGINT NULL,

    patient_id BIGINT NOT NULL,

    doctor_id BIGINT NOT NULL,

    prescription_date DATETIME NOT NULL,

    prescription_number VARCHAR(50) NOT NULL,

    remarks TEXT,

    status ENUM(
        'PENDING',
        'DISPENSED',
        'CANCELLED'
    ) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_prescription_patient
        FOREIGN KEY(patient_id)
        REFERENCES patients(id),

    CONSTRAINT fk_prescription_doctor
        FOREIGN KEY(doctor_id)
        REFERENCES doctors(id),

    CONSTRAINT fk_prescription_opd
        FOREIGN KEY(opd_visit_id)
        REFERENCES opd_visits(id),

    CONSTRAINT fk_prescription_admission
        FOREIGN KEY(admission_id)
        REFERENCES admissions(id),

    UNIQUE KEY uk_prescription(prescription_number)

);
CREATE TABLE pharmacy_sales (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    sale_number VARCHAR(50) NOT NULL,

    patient_id BIGINT,

    prescription_id BIGINT,

    invoice_id BIGINT,

    sale_date DATETIME,

    subtotal DECIMAL(12,2),

    discount DECIMAL(12,2),

    tax DECIMAL(12,2),

    total_amount DECIMAL(12,2),

    payment_status ENUM(
        'PENDING',
        'PAID',
        'PARTIAL'
    ) DEFAULT 'PENDING',

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_sale_patient
        FOREIGN KEY(patient_id)
        REFERENCES patients(id),

    CONSTRAINT fk_sale_prescription
        FOREIGN KEY(prescription_id)
        REFERENCES medicine_prescriptions(id),

    CONSTRAINT fk_sale_invoice
        FOREIGN KEY(invoice_id)
        REFERENCES invoices(id),

    UNIQUE KEY uk_sale(sale_number)

);
CREATE TABLE pharmacy_sale_items (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    sale_id BIGINT NOT NULL,

    medicine_id BIGINT NOT NULL,

    batch_id BIGINT,

    quantity INT,

    unit_price DECIMAL(12,2),

    discount DECIMAL(12,2),

    tax DECIMAL(12,2),

    total DECIMAL(12,2),

    CONSTRAINT fk_saleitem_sale
        FOREIGN KEY(sale_id)
        REFERENCES pharmacy_sales(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_saleitem_medicine
        FOREIGN KEY(medicine_id)
        REFERENCES medicines(id),

    CONSTRAINT fk_saleitem_batch
        FOREIGN KEY(batch_id)
        REFERENCES medicine_batches(id)

);
CREATE TABLE pharmacy_suppliers (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    supplier_code VARCHAR(50) NOT NULL,

    supplier_name VARCHAR(255) NOT NULL,

    contact_person VARCHAR(150),

    mobile VARCHAR(20),

    email VARCHAR(255),

    gst_number VARCHAR(50),

    address TEXT,

    city VARCHAR(100),

    state VARCHAR(100),

    country VARCHAR(100),

    postal_code VARCHAR(20),

    status ENUM(
        'ACTIVE',
        'INACTIVE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uk_supplier(supplier_code)

);
CREATE TABLE pharmacy_purchase_orders (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    purchase_order_number VARCHAR(50) NOT NULL,

    supplier_id BIGINT NOT NULL,

    order_date DATE,

    expected_delivery_date DATE,

    total_amount DECIMAL(12,2),

    status ENUM(
        'DRAFT',
        'ORDERED',
        'RECEIVED',
        'CANCELLED'
    ) DEFAULT 'DRAFT',

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_purchase_supplier
        FOREIGN KEY(supplier_id)
        REFERENCES pharmacy_suppliers(id),

    UNIQUE KEY uk_purchase_order(purchase_order_number)

);
CREATE TABLE purchase_order_items (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    purchase_order_id BIGINT NOT NULL,

    medicine_id BIGINT NOT NULL,

    ordered_quantity INT,

    received_quantity INT DEFAULT 0,

    purchase_price DECIMAL(12,2),

    total_amount DECIMAL(12,2),

    CONSTRAINT fk_po_item
        FOREIGN KEY(purchase_order_id)
        REFERENCES pharmacy_purchase_orders(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_po_medicine
        FOREIGN KEY(medicine_id)
        REFERENCES medicines(id)

);
CREATE TABLE supplier_payments (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    supplier_id BIGINT NOT NULL,

    purchase_order_id BIGINT,

    payment_date DATE,

    payment_method VARCHAR(100),

    amount DECIMAL(12,2),

    reference_number VARCHAR(100),

    status ENUM(
        'PENDING',
        'PAID'
    ) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_supplier_payment
        FOREIGN KEY(supplier_id)
        REFERENCES pharmacy_suppliers(id)

);
CREATE TABLE pharmacy_returns (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    return_number VARCHAR(50) NOT NULL,

    sale_id BIGINT,

    supplier_id BIGINT,

    return_type ENUM(
        'CUSTOMER',
        'SUPPLIER'
    ),

    return_date DATE,

    reason TEXT,

    total_amount DECIMAL(12,2),

    status ENUM(
        'PENDING',
        'APPROVED',
        'COMPLETED'
    ) DEFAULT 'PENDING',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_return_sale
        FOREIGN KEY(sale_id)
        REFERENCES pharmacy_sales(id),

    CONSTRAINT fk_return_supplier
        FOREIGN KEY(supplier_id)
        REFERENCES pharmacy_suppliers(id),

    UNIQUE KEY uk_return(return_number)

);
CREATE TABLE return_items (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    return_id BIGINT NOT NULL,

    medicine_id BIGINT NOT NULL,

    batch_id BIGINT,

    quantity INT,

    amount DECIMAL(12,2),

    reason TEXT,

    CONSTRAINT fk_return_item
        FOREIGN KEY(return_id)
        REFERENCES pharmacy_returns(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_return_item_medicine
        FOREIGN KEY(medicine_id)
        REFERENCES medicines(id)

);
CREATE TABLE pharmacy_stock_adjustments (

    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    adjustment_number VARCHAR(50) NOT NULL,

    medicine_id BIGINT NOT NULL,

    batch_id BIGINT,

    adjustment_type ENUM(
        'ADD',
        'REMOVE',
        'DAMAGED',
        'EXPIRED',
        'LOST'
    ),

    quantity INT,

    reason TEXT,

    adjusted_by BIGINT,

    adjustment_date DATETIME,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_adjustment_medicine
        FOREIGN KEY(medicine_id)
        REFERENCES medicines(id),

    CONSTRAINT fk_adjustment_batch
        FOREIGN KEY(batch_id)
        REFERENCES medicine_batches(id),

    UNIQUE KEY uk_adjustment(adjustment_number)

);