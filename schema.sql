CREATE DATABASE IF NOT EXISTS cyber_shield
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE cyber_shield;

CREATE TABLE IF NOT EXISTS users (
    user_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(254) NOT NULL,
    phone VARCHAR(30),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_users_email (email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS investigators (
    investigator_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(254) NOT NULL,
    badge_number VARCHAR(30) NOT NULL,
    department VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (investigator_id),
    UNIQUE KEY uq_investigators_email (email),
    UNIQUE KEY uq_investigators_badge_number (badge_number)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS complaints (
    complaint_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    investigator_id BIGINT UNSIGNED,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    crime_type ENUM(
        'Fraud',
        'Identity Theft',
        'Phishing',
        'Hacking',
        'Cyberbullying',
        'Other'
    ) NOT NULL,
    status ENUM(
        'Submitted',
        'Under Review',
        'In Progress',
        'Resolved',
        'Closed',
        'Rejected'
    ) NOT NULL DEFAULT 'Submitted',
    incident_date DATE NOT NULL,
    reported_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (complaint_id),
    UNIQUE KEY uq_complaints_id_user_id (complaint_id, user_id),
    KEY idx_complaints_user_reported (user_id, reported_at),
    KEY idx_complaints_investigator_status (investigator_id, status),
    KEY idx_complaints_status_reported (status, reported_at),
    KEY idx_complaints_crime_type (crime_type),
    CONSTRAINT chk_complaints_resolved_at
        CHECK (resolved_at IS NULL OR resolved_at >= reported_at),
    CONSTRAINT fk_complaints_user
        FOREIGN KEY (user_id) REFERENCES users (user_id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_complaints_investigator
        FOREIGN KEY (investigator_id) REFERENCES investigators (investigator_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS investigation_logs (
    log_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    complaint_id BIGINT UNSIGNED NOT NULL,
    investigator_id BIGINT UNSIGNED,
    action VARCHAR(150) NOT NULL,
    details TEXT NOT NULL,
    logged_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (log_id),
    KEY idx_logs_complaint_logged (complaint_id, logged_at),
    KEY idx_logs_investigator_logged (investigator_id, logged_at),
    CONSTRAINT fk_logs_complaint
        FOREIGN KEY (complaint_id) REFERENCES complaints (complaint_id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_logs_investigator
        FOREIGN KEY (investigator_id) REFERENCES investigators (investigator_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS feedback (
    feedback_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    complaint_id BIGINT UNSIGNED NOT NULL,
    user_id BIGINT UNSIGNED NOT NULL,
    rating TINYINT UNSIGNED NOT NULL,
    comment TEXT,
    submitted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (feedback_id),
    UNIQUE KEY uq_feedback_complaint (complaint_id),
    KEY idx_feedback_user_submitted (user_id, submitted_at),
    KEY idx_feedback_rating (rating),
    CONSTRAINT chk_feedback_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT fk_feedback_complaint_user
        FOREIGN KEY (complaint_id, user_id)
        REFERENCES complaints (complaint_id, user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;
