-- Queue Management System PostgreSQL Database Setup
-- Version: 1.0
-- Database: PostgreSQL 14+

-- ==================== DATABASE SETUP ====================

-- Create database (run this separately if needed)
-- CREATE DATABASE queue_management_system;

-- Connect to the database
-- \c queue_management_system;

-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ==================== CUSTOM TYPES ====================

-- License Types
CREATE TYPE license_type AS ENUM ('basic', 'standard', 'premium', 'enterprise');

-- Counter Types
CREATE TYPE counter_type AS ENUM ('regular', 'priority', 'vip');

-- User Roles
CREATE TYPE user_role AS ENUM ('super_admin', 'client_admin', 'branch_manager', 'counter_staff', 'viewer');

-- Token Priority Types
CREATE TYPE priority_type AS ENUM ('regular', 'senior', 'pregnant', 'disabled', 'vip');

-- Token Source Types
CREATE TYPE token_source AS ENUM ('kiosk', 'mobile_app', 'web', 'manual');

-- Token Status Types
CREATE TYPE token_status AS ENUM ('waiting', 'called', 'serving', 'completed', 'cancelled', 'no_show');

-- Token Call Response Types
CREATE TYPE call_response AS ENUM ('answered', 'no_response', 'postponed');

-- Printer Types
CREATE TYPE printer_type AS ENUM ('thermal', 'laser', 'inkjet');

-- Connection Types
CREATE TYPE connection_type AS ENUM ('network', 'usb', 'bluetooth');

-- Screen Types
CREATE TYPE screen_type AS ENUM ('token_display', 'counter_display', 'waiting_area');

-- Announcement Types
CREATE TYPE announcement_type AS ENUM ('info', 'warning', 'urgent');

-- Announcement Voice Types
CREATE TYPE voice_type AS ENUM ('male', 'female');

-- Log Levels
CREATE TYPE log_level AS ENUM ('debug', 'info', 'warning', 'error', 'critical');

-- ==================== CLIENT & LICENSING TABLES ====================

-- Clients Table
CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    client_code VARCHAR(50) UNIQUE NOT NULL,
    company_name VARCHAR(200) NOT NULL,
    license_type license_type NOT NULL,
    license_expiry_date DATE NOT NULL,
    max_branches INTEGER NOT NULL DEFAULT 1,
    max_users INTEGER NOT NULL DEFAULT 10,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_clients_client_code ON clients(client_code);
CREATE INDEX idx_clients_is_active ON clients(is_active);

-- Brands Table
CREATE TABLE brands (
    id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
    brand_name VARCHAR(200) NOT NULL,
    brand_code VARCHAR(50) UNIQUE NOT NULL,
    logo_url VARCHAR(500),
    primary_color VARCHAR(7), -- hex color
    secondary_color VARCHAR(7),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_brands_client_id ON brands(client_id);
CREATE INDEX idx_brands_brand_code ON brands(brand_code);
CREATE INDEX idx_brands_is_active ON brands(is_active);

-- ==================== BRANCH MANAGEMENT TABLES ====================

-- Branches Table
CREATE TABLE branches (
    id SERIAL PRIMARY KEY,
    brand_id INTEGER NOT NULL REFERENCES brands(id) ON DELETE CASCADE,
    branch_code VARCHAR(50) NOT NULL,
    branch_name VARCHAR(200) NOT NULL,
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    phone VARCHAR(20),
    email VARCHAR(100),
    timezone VARCHAR(50) DEFAULT 'UTC',
    opening_time TIME,
    closing_time TIME,
    working_days JSONB, -- ["MON", "TUE", "WED", "THU", "FRI"]
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_brand_branch_code UNIQUE(brand_id, branch_code)
);

CREATE INDEX idx_branches_brand_id ON branches(brand_id);
CREATE INDEX idx_branches_branch_code ON branches(branch_code);
CREATE INDEX idx_branches_is_active ON branches(is_active);

-- ==================== SERVICE MANAGEMENT TABLES ====================

-- Services Table
CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    brand_id INTEGER NOT NULL REFERENCES brands(id) ON DELETE CASCADE,
    service_code VARCHAR(50) NOT NULL,
    service_name VARCHAR(200) NOT NULL,
    description TEXT,
    icon_url VARCHAR(500),
    priority INTEGER DEFAULT 0, -- higher priority services shown first
    avg_service_time_minutes INTEGER DEFAULT 15,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_brand_service_code UNIQUE(brand_id, service_code)
);

CREATE INDEX idx_services_brand_id ON services(brand_id);
CREATE INDEX idx_services_service_code ON services(service_code);
CREATE INDEX idx_services_is_active ON services(is_active);

-- Branch Services Table
CREATE TABLE branch_services (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    service_id INTEGER NOT NULL REFERENCES services(id) ON DELETE CASCADE,
    is_available BOOLEAN DEFAULT true,
    custom_avg_time_minutes INTEGER, -- override brand level avg time
    daily_token_limit INTEGER, -- max tokens per day for this service
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_branch_service UNIQUE(branch_id, service_id)
);

CREATE INDEX idx_branch_services_branch_id ON branch_services(branch_id);
CREATE INDEX idx_branch_services_service_id ON branch_services(service_id);

-- ==================== COUNTER MANAGEMENT TABLES ====================

-- Counters Table
CREATE TABLE counters (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    counter_number VARCHAR(10) NOT NULL,
    counter_name VARCHAR(100),
    counter_type counter_type DEFAULT 'regular',
    floor_number INTEGER,
    section VARCHAR(50),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_branch_counter_number UNIQUE(branch_id, counter_number)
);

CREATE INDEX idx_counters_branch_id ON counters(branch_id);
CREATE INDEX idx_counters_counter_number ON counters(counter_number);
CREATE INDEX idx_counters_is_active ON counters(is_active);

-- Counter Services Table
CREATE TABLE counter_services (
    id SERIAL PRIMARY KEY,
    counter_id INTEGER NOT NULL REFERENCES counters(id) ON DELETE CASCADE,
    service_id INTEGER NOT NULL REFERENCES services(id) ON DELETE CASCADE,
    priority INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_counter_service UNIQUE(counter_id, service_id)
);

CREATE INDEX idx_counter_services_counter_id ON counter_services(counter_id);
CREATE INDEX idx_counter_services_service_id ON counter_services(service_id);

-- ==================== USER MANAGEMENT TABLES ====================

-- Users Table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(200) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone VARCHAR(20),
    role user_role NOT NULL,
    is_active BOOLEAN DEFAULT true,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_client_id ON users(client_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_is_active ON users(is_active);

-- User Branches Table
CREATE TABLE user_branches (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_user_branch UNIQUE(user_id, branch_id)
);

CREATE INDEX idx_user_branches_user_id ON user_branches(user_id);
CREATE INDEX idx_user_branches_branch_id ON user_branches(branch_id);

-- Counter Assignments Table
CREATE TABLE counter_assignments (
    id SERIAL PRIMARY KEY,
    counter_id INTEGER NOT NULL REFERENCES counters(id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    unassigned_at TIMESTAMP WITH TIME ZONE,
    is_current BOOLEAN DEFAULT true
);

CREATE INDEX idx_counter_assignments_counter_id ON counter_assignments(counter_id);
CREATE INDEX idx_counter_assignments_user_id ON counter_assignments(user_id);
CREATE INDEX idx_counter_assignments_is_current ON counter_assignments(is_current);

-- ==================== DEVICE MANAGEMENT TABLES ====================

-- Kiosks Table
CREATE TABLE kiosks (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    kiosk_code VARCHAR(50) UNIQUE NOT NULL,
    kiosk_name VARCHAR(100),
    location_description TEXT,
    ip_address INET,
    mac_address MACADDR,
    last_heartbeat TIMESTAMP WITH TIME ZONE,
    is_online BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_kiosks_branch_id ON kiosks(branch_id);
CREATE INDEX idx_kiosks_kiosk_code ON kiosks(kiosk_code);
CREATE INDEX idx_kiosks_is_active ON kiosks(is_active);

-- Printers Table
CREATE TABLE printers (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    printer_code VARCHAR(50) UNIQUE NOT NULL,
    printer_name VARCHAR(100),
    printer_type printer_type DEFAULT 'thermal',
    model VARCHAR(100),
    ip_address INET,
    connection_type connection_type DEFAULT 'network',
    assigned_to_kiosk_id INTEGER REFERENCES kiosks(id) ON DELETE SET NULL,
    is_default BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_printers_branch_id ON printers(branch_id);
CREATE INDEX idx_printers_printer_code ON printers(printer_code);
CREATE INDEX idx_printers_is_active ON printers(is_active);

-- Display Screens Table
CREATE TABLE display_screens (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    screen_code VARCHAR(50) UNIQUE NOT NULL,
    screen_name VARCHAR(100),
    location_description TEXT,
    screen_type screen_type NOT NULL,
    ip_address INET,
    resolution VARCHAR(20), -- e.g., "1920x1080"
    last_heartbeat TIMESTAMP WITH TIME ZONE,
    is_online BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_display_screens_branch_id ON display_screens(branch_id);
CREATE INDEX idx_display_screens_screen_code ON display_screens(screen_code);
CREATE INDEX idx_display_screens_screen_type ON display_screens(screen_type);
CREATE INDEX idx_display_screens_is_active ON display_screens(is_active);

-- ==================== TOKEN MANAGEMENT TABLES ====================

-- Tokens Table
CREATE TABLE tokens (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    token_number VARCHAR(20) NOT NULL,
    token_display VARCHAR(10) NOT NULL, -- e.g., "A001", "B023"
    service_id INTEGER NOT NULL REFERENCES services(id),
    priority_type priority_type DEFAULT 'regular',
    source token_source NOT NULL,
    source_device_id VARCHAR(100), -- kiosk_id or mobile device id
    
    -- Customer Information (optional)
    customer_name VARCHAR(200),
    customer_phone VARCHAR(20),
    customer_email VARCHAR(200),
    
    -- Status Management
    status token_status DEFAULT 'waiting',
    
    -- Counter Assignment
    assigned_counter_id INTEGER REFERENCES counters(id) ON DELETE SET NULL,
    served_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    queue_joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    called_at TIMESTAMP WITH TIME ZONE,
    service_started_at TIMESTAMP WITH TIME ZONE,
    service_completed_at TIMESTAMP WITH TIME ZONE,
    cancelled_at TIMESTAMP WITH TIME ZONE,
    
    -- Metrics
    estimated_wait_time_minutes INTEGER,
    actual_wait_time_minutes INTEGER,
    service_time_minutes INTEGER,
    
    CONSTRAINT unique_branch_token_date UNIQUE(branch_id, token_number, created_at)
);

CREATE INDEX idx_tokens_branch_id ON tokens(branch_id);
CREATE INDEX idx_tokens_token_number ON tokens(token_number);
CREATE INDEX idx_tokens_service_id ON tokens(service_id);
CREATE INDEX idx_tokens_status ON tokens(status);
CREATE INDEX idx_tokens_created_at ON tokens(created_at);
CREATE INDEX idx_tokens_assigned_counter_id ON tokens(assigned_counter_id);

-- Token Calls Table
CREATE TABLE token_calls (
    id SERIAL PRIMARY KEY,
    token_id INTEGER NOT NULL REFERENCES tokens(id) ON DELETE CASCADE,
    counter_id INTEGER NOT NULL REFERENCES counters(id) ON DELETE CASCADE,
    called_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    call_number INTEGER NOT NULL DEFAULT 1, -- track multiple calls
    called_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    response call_response DEFAULT 'no_response',
    responded_at TIMESTAMP WITH TIME ZONE
);

CREATE INDEX idx_token_calls_token_id ON token_calls(token_id);
CREATE INDEX idx_token_calls_counter_id ON token_calls(counter_id);
CREATE INDEX idx_token_calls_called_at ON token_calls(called_at);

-- Token Transfers Table
CREATE TABLE token_transfers (
    id SERIAL PRIMARY KEY,
    token_id INTEGER NOT NULL REFERENCES tokens(id) ON DELETE CASCADE,
    from_counter_id INTEGER REFERENCES counters(id) ON DELETE SET NULL,
    to_counter_id INTEGER NOT NULL REFERENCES counters(id) ON DELETE CASCADE,
    from_service_id INTEGER REFERENCES services(id) ON DELETE SET NULL,
    to_service_id INTEGER NOT NULL REFERENCES services(id) ON DELETE CASCADE,
    transferred_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    reason TEXT,
    transferred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_token_transfers_token_id ON token_transfers(token_id);
CREATE INDEX idx_token_transfers_transferred_at ON token_transfers(transferred_at);

-- ==================== ANALYTICS & REPORTING TABLES ====================

-- Daily Statistics Table
CREATE TABLE daily_statistics (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    service_id INTEGER REFERENCES services(id) ON DELETE CASCADE,
    counter_id INTEGER REFERENCES counters(id) ON DELETE CASCADE,
    date DATE NOT NULL,
    
    -- Token Statistics
    total_tokens_issued INTEGER DEFAULT 0,
    total_tokens_served INTEGER DEFAULT 0,
    total_tokens_cancelled INTEGER DEFAULT 0,
    total_tokens_no_show INTEGER DEFAULT 0,
    
    -- Time Statistics (in minutes)
    avg_wait_time FLOAT,
    max_wait_time INTEGER,
    min_wait_time INTEGER,
    avg_service_time FLOAT,
    max_service_time INTEGER,
    min_service_time INTEGER,
    
    -- Peak Hours
    peak_hour INTEGER CHECK (peak_hour >= 0 AND peak_hour <= 23), -- 0-23
    peak_hour_tokens INTEGER,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT unique_daily_stats UNIQUE(branch_id, service_id, counter_id, date)
);

CREATE INDEX idx_daily_statistics_branch_id ON daily_statistics(branch_id);
CREATE INDEX idx_daily_statistics_service_id ON daily_statistics(service_id);
CREATE INDEX idx_daily_statistics_counter_id ON daily_statistics(counter_id);
CREATE INDEX idx_daily_statistics_date ON daily_statistics(date);

-- Feedback Table
CREATE TABLE feedback (
    id SERIAL PRIMARY KEY,
    token_id INTEGER REFERENCES tokens(id) ON DELETE SET NULL,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    service_id INTEGER REFERENCES services(id) ON DELETE SET NULL,
    counter_id INTEGER REFERENCES counters(id) ON DELETE SET NULL,
    
    -- Ratings
    overall_rating INTEGER NOT NULL CHECK (overall_rating >= 1 AND overall_rating <= 5),
    wait_time_rating INTEGER CHECK (wait_time_rating >= 1 AND wait_time_rating <= 5),
    service_quality_rating INTEGER CHECK (service_quality_rating >= 1 AND service_quality_rating <= 5),
    staff_behavior_rating INTEGER CHECK (staff_behavior_rating >= 1 AND staff_behavior_rating <= 5),
    
    -- Feedback
    comments TEXT,
    suggestions TEXT,
    
    -- Customer Contact (optional)
    customer_name VARCHAR(200),
    customer_phone VARCHAR(20),
    customer_email VARCHAR(200),
    
    submitted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_feedback_token_id ON feedback(token_id);
CREATE INDEX idx_feedback_branch_id ON feedback(branch_id);
CREATE INDEX idx_feedback_submitted_at ON feedback(submitted_at);

-- ==================== CONFIGURATION & SETTINGS TABLES ====================

-- Branch Settings Table
CREATE TABLE branch_settings (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER UNIQUE NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    
    -- Token Settings
    token_prefix VARCHAR(5) DEFAULT '',
    token_start_number INTEGER DEFAULT 1,
    reset_token_daily BOOLEAN DEFAULT true,
    
    -- Queue Settings
    max_queue_size INTEGER DEFAULT 999,
    auto_call_next BOOLEAN DEFAULT true,
    call_retry_times INTEGER DEFAULT 3,
    call_retry_interval_seconds INTEGER DEFAULT 30,
    
    -- Display Settings
    display_last_tokens INTEGER DEFAULT 5,
    announcement_voice voice_type DEFAULT 'female',
    announcement_language VARCHAR(10) DEFAULT 'en',
    
    -- Notification Settings
    enable_sms_notifications BOOLEAN DEFAULT false,
    enable_email_notifications BOOLEAN DEFAULT false,
    enable_push_notifications BOOLEAN DEFAULT true,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_branch_settings_branch_id ON branch_settings(branch_id);

-- Announcements Table
CREATE TABLE announcements (
    id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    announcement_type announcement_type DEFAULT 'info',
    target_screens JSONB, -- ["token_display", "counter_display"]
    is_active BOOLEAN DEFAULT true,
    start_datetime TIMESTAMP WITH TIME ZONE,
    end_datetime TIMESTAMP WITH TIME ZONE,
    created_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_announcements_branch_id ON announcements(branch_id);
CREATE INDEX idx_announcements_is_active ON announcements(is_active);
CREATE INDEX idx_announcements_start_datetime ON announcements(start_datetime);
CREATE INDEX idx_announcements_end_datetime ON announcements(end_datetime);

-- ==================== AUDIT & LOGGING TABLES ====================

-- Audit Logs Table
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    branch_id INTEGER REFERENCES branches(id) ON DELETE SET NULL,
    entity_type VARCHAR(50) NOT NULL, -- 'token', 'counter', 'service', etc.
    entity_id INTEGER NOT NULL,
    action VARCHAR(50) NOT NULL, -- 'create', 'update', 'delete', 'call', 'serve', etc.
    old_values JSONB,
    new_values JSONB,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_branch_id ON audit_logs(branch_id);
CREATE INDEX idx_audit_logs_entity_type ON audit_logs(entity_type);
CREATE INDEX idx_audit_logs_entity_id ON audit_logs(entity_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

-- System Logs Table
CREATE TABLE system_logs (
    id SERIAL PRIMARY KEY,
    log_level log_level NOT NULL,
    component VARCHAR(100) NOT NULL, -- 'kiosk', 'printer', 'display', 'api', etc.
    message TEXT NOT NULL,
    details JSONB,
    branch_id INTEGER REFERENCES branches(id) ON DELETE SET NULL,
    device_id VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_system_logs_log_level ON system_logs(log_level);
CREATE INDEX idx_system_logs_component ON system_logs(component);
CREATE INDEX idx_system_logs_branch_id ON system_logs(branch_id);
CREATE INDEX idx_system_logs_created_at ON system_logs(created_at);

-- ==================== TRIGGERS FOR UPDATED_AT ====================

-- Create a function to update the updated_at column
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Add triggers for all tables with updated_at column
CREATE TRIGGER update_clients_updated_at BEFORE UPDATE ON clients
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_brands_updated_at BEFORE UPDATE ON brands
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_branches_updated_at BEFORE UPDATE ON branches
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_services_updated_at BEFORE UPDATE ON services
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_counters_updated_at BEFORE UPDATE ON counters
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_kiosks_updated_at BEFORE UPDATE ON kiosks
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_printers_updated_at BEFORE UPDATE ON printers
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_display_screens_updated_at BEFORE UPDATE ON display_screens
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_daily_statistics_updated_at BEFORE UPDATE ON daily_statistics
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_branch_settings_updated_at BEFORE UPDATE ON branch_settings
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_announcements_updated_at BEFORE UPDATE ON announcements
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ==================== USEFUL FUNCTIONS ====================

-- Function to calculate wait time for tokens
CREATE OR REPLACE FUNCTION calculate_wait_time(p_token_id INTEGER)
RETURNS INTEGER AS $$
DECLARE
    v_wait_time INTEGER;
BEGIN
    SELECT EXTRACT(EPOCH FROM (
        COALESCE(service_started_at, called_at, CURRENT_TIMESTAMP) - queue_joined_at
    )) / 60
    INTO v_wait_time
    FROM tokens
    WHERE id = p_token_id;
    
    RETURN v_wait_time;
END;
$$ LANGUAGE plpgsql;

-- Function to get next token number for a branch
CREATE OR REPLACE FUNCTION get_next_token_number(p_branch_id INTEGER)
RETURNS VARCHAR AS $$
DECLARE
    v_prefix VARCHAR(5);
    v_start_number INTEGER;
    v_reset_daily BOOLEAN;
    v_next_number INTEGER;
    v_token_number VARCHAR(20);
BEGIN
    -- Get branch settings
    SELECT token_prefix, token_start_number, reset_token_daily
    INTO v_prefix, v_start_number, v_reset_daily
    FROM branch_settings
    WHERE branch_id = p_branch_id;
    
    -- If no settings, use defaults
    IF v_prefix IS NULL THEN
        v_prefix := '';
        v_start_number := 1;
        v_reset_daily := true;
    END IF;
    
    -- Get next number based on reset policy
    IF v_reset_daily THEN
        SELECT COALESCE(MAX(CAST(SUBSTRING(token_number FROM LENGTH(v_prefix) + 1) AS INTEGER)), v_start_number - 1) + 1
        INTO v_next_number
        FROM tokens
        WHERE branch_id = p_branch_id
        AND DATE(created_at) = CURRENT_DATE;
    ELSE
        SELECT COALESCE(MAX(CAST(SUBSTRING(token_number FROM LENGTH(v_prefix) + 1) AS INTEGER)), v_start_number - 1) + 1
        INTO v_next_number
        FROM tokens
        WHERE branch_id = p_branch_id;
    END IF;
    
    v_token_number := v_prefix || LPAD(v_next_number::TEXT, 4, '0');
    
    RETURN v_token_number;
END;
$$ LANGUAGE plpgsql;

-- Function to get queue position
CREATE OR REPLACE FUNCTION get_queue_position(p_token_id INTEGER)
RETURNS INTEGER AS $$
DECLARE
    v_position INTEGER;
    v_branch_id INTEGER;
    v_service_id INTEGER;
    v_created_at TIMESTAMP WITH TIME ZONE;
BEGIN
    SELECT branch_id, service_id, created_at
    INTO v_branch_id, v_service_id, v_created_at
    FROM tokens
    WHERE id = p_token_id;
    
    SELECT COUNT(*) + 1
    INTO v_position
    FROM tokens
    WHERE branch_id = v_branch_id
    AND service_id = v_service_id
    AND status = 'waiting'
    AND created_at < v_created_at;
    
    RETURN v_position;
END;
$$ LANGUAGE plpgsql;

-- ==================== VIEWS FOR REPORTING ====================

-- Current Queue Status View
CREATE VIEW queue_status AS
SELECT 
    t.id AS token_id,
    t.token_display,
    b.branch_name,
    s.service_name,
    t.priority_type,
    t.status,
    c.counter_number,
    t.created_at,
    t.estimated_wait_time_minutes,
    get_queue_position(t.id) AS queue_position
FROM tokens t
JOIN branches b ON t.branch_id = b.id
JOIN services s ON t.service_id = s.id
LEFT JOIN counters c ON t.assigned_counter_id = c.id
WHERE t.status IN ('waiting', 'called', 'serving')
AND DATE(t.created_at) = CURRENT_DATE;

-- Counter Performance View
CREATE VIEW counter_performance AS
SELECT 
    c.id AS counter_id,
    c.counter_number,
    b.branch_name,
    COUNT(DISTINCT t.id) AS tokens_served,
    AVG(t.service_time_minutes) AS avg_service_time,
    AVG(t.actual_wait_time_minutes) AS avg_wait_time,
    DATE(t.service_completed_at) AS service_date
FROM counters c
JOIN branches b ON c.branch_id = b.id
LEFT JOIN tokens t ON c.id = t.assigned_counter_id
WHERE t.status = 'completed'
GROUP BY c.id, c.counter_number, b.branch_name, DATE(t.service_completed_at);

-- Service Statistics View
CREATE VIEW service_statistics AS
SELECT 
    s.id AS service_id,
    s.service_name,
    b.brand_name,
    COUNT(t.id) AS total_tokens,
    AVG(t.actual_wait_time_minutes) AS avg_wait_time,
    AVG(t.service_time_minutes) AS avg_service_time,
    DATE(t.created_at) AS date
FROM services s
JOIN brands b ON s.brand_id = b.id
LEFT JOIN tokens t ON s.id = t.service_id
GROUP BY s.id, s.service_name, b.brand_name, DATE(t.created_at);

-- ==================== INITIAL DATA (OPTIONAL) ====================

-- Insert default super admin user (password: admin123)
-- Note: Use proper password hashing in production
INSERT INTO clients (client_code, company_name, license_type, license_expiry_date, max_branches, max_users)
VALUES ('SYSTEM', 'System Client', 'enterprise', '2099-12-31', 9999, 9999);

INSERT INTO users (client_id, username, email, password_hash, first_name, last_name, role)
VALUES (
    (SELECT id FROM