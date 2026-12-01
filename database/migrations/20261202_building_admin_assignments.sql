-- Building-based administrator model.
-- Apply once to each database before deploying the matching application version.
-- Existing college_admin accounts are intentionally left unassigned; assign them
-- to a building explicitly after reviewing that database's administrator records.

ALTER TABLE users
  ADD COLUMN assigned_building VARCHAR(100) NULL,
  ADD UNIQUE KEY uq_users_assigned_building (assigned_building);
