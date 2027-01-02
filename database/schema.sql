-- ==========================================
-- CAMPUS CLINIC APPOINTMENT CHATBOT
-- DATABASE SCHEMA
-- ==========================================

-- Enable foreign key constraints
PRAGMA foreign_keys = ON;

-- ==========================================
-- 1. STUDENT TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_number TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 2. APPOINTMENT TYPE TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS appointment_types (
    type_id INTEGER PRIMARY KEY AUTOINCREMENT,
    type_name TEXT NOT NULL UNIQUE,
    description TEXT
);

-- ==========================================
-- 3. ADMINISTRATOR TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS administrators (
    admin_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL
);

-- ==========================================
-- 4. APPOINTMENT SLOT TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS appointment_slots (
    slot_id INTEGER PRIMARY KEY AUTOINCREMENT,
    appointment_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    admin_id INTEGER NOT NULL,

    FOREIGN KEY (admin_id)
        REFERENCES administrators(admin_id)
        ON DELETE RESTRICT,

    CHECK (end_time > start_time)
);

-- ==========================================
-- 5. APPOINTMENTS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS appointments (
    appointment_id INTEGER PRIMARY KEY AUTOINCREMENT,

    student_id INTEGER NOT NULL,
    type_id INTEGER NOT NULL,
    slot_id INTEGER NOT NULL,

    reference_code TEXT NOT NULL UNIQUE,

    status TEXT NOT NULL DEFAULT 'Booked'
        CHECK (status IN ('Booked', 'Cancelled', 'Completed')),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE RESTRICT,

    FOREIGN KEY (type_id)
        REFERENCES appointment_types(type_id)
        ON DELETE RESTRICT,

    FOREIGN KEY (slot_id)
        REFERENCES appointment_slots(slot_id)
        ON DELETE RESTRICT
);


-- ==========================================
-- PREVENT DUPLICATE ACTIVE BOOKINGS
-- ==========================================

CREATE UNIQUE INDEX IF NOT EXISTS
idx_one_active_booking_per_slot
ON appointments(slot_id)
WHERE status = 'Booked';