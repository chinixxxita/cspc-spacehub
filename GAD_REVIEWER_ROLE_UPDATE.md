CSPC SPACEHUB — DEDICATED GAD REVIEWER UPDATE
================================================

What changed
------------
1. Added the `gad_reviewer` account role.
2. System Administrator can create GAD Reviewer accounts from the
   System Administration page, deactivate/reactivate them, and reset
   their passwords.
3. New GAD Reviewers are created with a generated temporary password
   and `must_change_password = TRUE`.
4. GAD Reviewer login redirects to `/gad-admin`.
5. GAD review has a separate dashboard and detail page:
   - GET /gad-admin
   - GET /gad-admin/:id
   - POST /gad-admin/:id/status
6. Opening a confidential report automatically inserts a VIEW event in
   `gad_access_logs`. Updating status automatically inserts an
   UPDATE_STATUS event. The access log does not copy report contents.
7. GAD Reviewer role is blocked from reservation, Building Admin, and
   System Admin routes by an application-level allowlist. Essential
   account pages and logout remain available.
8. System Administrator no longer has GAD report-review permissions.
9. Public registration remains limited to Student and Faculty.

Database migration
------------------
Run this migration on BOTH local and production databases before
creating any GAD Reviewer account:

  database/migrations/20261203_gad_reviewer_role.sql

The existing GAD report tables are still created by:

  database/migrations/20261203_gad_safe_space.sql

If the GAD tables have not yet been created, run the GAD safe-space
migration as well. Back up the database before applying migrations.

Local PowerShell example:
  cd C:\xampp\htdocs\cspc-spacehub
  Get-Content .\database\migrations\20261203_gad_reviewer_role.sql -Raw |
    & "C:\xampp\mysql\bin\mysql.exe" -u root cspc_spacehub

If MySQL root has a password, add `-p` after `-u root`.

Deployment
----------
Commit and deploy the updated application files. Apply the role migration
to the production database before using the new account-creation form.
Do not put database passwords or .env values in source control.

Suggested verification
----------------------
1. Log in as System Administrator and create a GAD Reviewer.
2. Confirm the temporary password is displayed once and requires a
   password change on first login.
3. Log in as the GAD Reviewer and confirm redirect to /gad-admin.
4. Confirm the reviewer can list reports, open a report, and update status.
5. Query gad_access_logs and confirm VIEW and UPDATE_STATUS events appear.
6. Try /system-admin, /admin/requests, /reservations/my, /rooms,
   /calendar, and /support while logged in as GAD Reviewer. These should
   be denied.
7. Deactivate the reviewer from System Administration and confirm the
   reviewer loses access.
8. Confirm Student, Faculty, Building Administrator, and System
   Administrator login flows still work.

Important
---------
The code changes have been syntax-checked with `node --check`. This
package has not been connected to your local or production database,
and browser-based end-to-end testing has not been performed. Apply the
migration and test in local development before deploying to production.
