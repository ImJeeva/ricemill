-- ═══════════════════════════════════════════════════
--  Rice Mill Management System — Database Schema
-- ═══════════════════════════════════════════════════

CREATE DATABASE IF NOT EXISTS ricemill_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ricemill_db;

-- ── Users ──────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role     VARCHAR(20)  DEFAULT 'ADMIN',
    active   TINYINT(1)   DEFAULT 1
);

-- Default admin users (change passwords after first login!)
INSERT IGNORE INTO users (username, password, role) VALUES
    ('admin1', 'admin123', 'ADMIN'),
    ('admin2', 'admin123', 'ADMIN');

-- ── Orders ─────────────────────────────────────────
CREATE TABLE IF NOT EXISTS orders (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    customer_name  VARCHAR(100) NOT NULL,
    phone          VARCHAR(15),
    rice_type      VARCHAR(100) NOT NULL,
    weight         DOUBLE       NOT NULL,
    unit           VARCHAR(5)   NOT NULL DEFAULT 'kg',
    service_type   ENUM('STEAM_MILL','STEAM_ONLY','MILL_ONLY') NOT NULL,
    rate_per_kg    DOUBLE       DEFAULT 0,
    total_amount   DOUBLE       DEFAULT 0,
    payment_status ENUM('PENDING','PAID') DEFAULT 'PENDING',
    payment_mode   ENUM('CASH','UPI','BANK'),
    status         ENUM('RECEIVED','STEAMING','MILLING','READY','DELIVERED') DEFAULT 'RECEIVED',
    notes          TEXT,
    order_date     DATE         NOT NULL,
    created_at     DATETIME     DEFAULT CURRENT_TIMESTAMP,
    updated_at     DATETIME     ON UPDATE CURRENT_TIMESTAMP
);

-- ── Stock Entries ──────────────────────────────────
CREATE TABLE IF NOT EXISTS stock_entries (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    product     ENUM('RAW_RICE','STEAMED_RICE','MIRCHI_POWDER','MALLI_POWDER','THAVOOTU') NOT NULL,
    type        ENUM('INCOMING','OUTGOING') NOT NULL,
    quantity    DOUBLE      NOT NULL,
    note        VARCHAR(200),
    entry_date  DATE        NOT NULL,
    created_at  DATETIME    DEFAULT CURRENT_TIMESTAMP
);

-- ── Mill Settings ──────────────────────────────────
CREATE TABLE IF NOT EXISTS mill_settings (
    id               INT PRIMARY KEY DEFAULT 1,
    mill_name        VARCHAR(200),
    address          TEXT,
    phone            VARCHAR(15),
    steam_mill_rate  DOUBLE DEFAULT 6.0,
    steam_only_rate  DOUBLE DEFAULT 2.5,
    mill_only_rate   DOUBLE DEFAULT 3.5,
    mirchi_rate      DOUBLE DEFAULT 80.0,
    malli_rate       DOUBLE DEFAULT 120.0,
    thavootu_rate    DOUBLE DEFAULT 5.0
);

-- Default settings row
INSERT IGNORE INTO mill_settings (id, mill_name, address, phone)
    VALUES (1, 'Sri Murugan Rice Mill', '123, Mill Road, Trichy', '9876543210');
