-- Dynamic campus building directory. Run once on each database before deploying.
CREATE TABLE IF NOT EXISTS buildings (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  status ENUM('Active','Inactive') NOT NULL DEFAULT 'Active',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_buildings_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO buildings (name, status) VALUES
  ('CCS Building', 'Active'),
  ('Academic Building 1', 'Active'),
  ('Academic Building 2', 'Active'),
  ('Academic Building 3', 'Active'),
  ('Green Building', 'Active');
