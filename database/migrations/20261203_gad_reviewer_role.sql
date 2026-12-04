-- Add a dedicated role for personnel authorized to review confidential GAD submissions.
-- Apply once to the target database before creating GAD Reviewer accounts.
ALTER TABLE users
  MODIFY COLUMN role ENUM(
    'student',
    'faculty',
    'admin',
    'college_admin',
    'system_admin',
    'gad_reviewer'
  ) NOT NULL DEFAULT 'student';
