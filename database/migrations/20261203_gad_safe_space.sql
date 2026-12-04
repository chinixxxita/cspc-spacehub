-- GAD Option C: confidential Safe Space and Accommodation Support
-- Apply once to the target database. Sensitive report details are not copied to audit_logs.
CREATE TABLE IF NOT EXISTS gad_reports (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  reference_no CHAR(32) NOT NULL UNIQUE,
  reporter_user_id INT UNSIGNED NULL,
  report_type ENUM('Safety concern','Accommodation request','Confidential feedback') NOT NULL,
  category VARCHAR(80) NOT NULL,
  incident_or_needed_date DATE NULL,
  location VARCHAR(180) NULL,
  description TEXT NOT NULL,
  is_anonymous BOOLEAN NOT NULL DEFAULT FALSE,
  preferred_contact VARCHAR(180) NULL,
  status ENUM('Received','Under Review','Action Required','Resolved','Closed') NOT NULL DEFAULT 'Received',
  admin_response TEXT NULL,
  reviewed_by INT UNSIGNED NULL,
  reviewed_at DATETIME NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_gad_reporter FOREIGN KEY (reporter_user_id) REFERENCES users(id) ON DELETE SET NULL,
  CONSTRAINT fk_gad_reviewer FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_gad_status_created (status, created_at),
  INDEX idx_gad_reporter_created (reporter_user_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS gad_access_logs (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  actor_user_id INT UNSIGNED NULL,
  report_id BIGINT UNSIGNED NOT NULL,
  action ENUM('VIEW','UPDATE_STATUS') NOT NULL,
  ip_address VARCHAR(64) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_gad_access_actor FOREIGN KEY (actor_user_id) REFERENCES users(id) ON DELETE SET NULL,
  CONSTRAINT fk_gad_access_report FOREIGN KEY (report_id) REFERENCES gad_reports(id) ON DELETE CASCADE,
  INDEX idx_gad_access_report_created (report_id, created_at),
  INDEX idx_gad_access_actor_created (actor_user_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
