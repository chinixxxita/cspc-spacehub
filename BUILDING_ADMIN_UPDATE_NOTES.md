# CSPC SpaceHub — Building Administrator Update

## What changed
- Building Administrators remain stored with the internal `college_admin` role for compatibility, but authorization now uses `users.assigned_building`.
- Building Administrator access is checked against the database on every admin request and fails closed when the account is inactive or has no building assignment.
- System Administration now supports creating one Building Administrator account per building, deactivating/reactivating it, and resetting its password.
- The System Administrator can add colleges independently of buildings.
- Facility forms let a Building Administrator select the owning college while the assigned building is fixed by the server.
- Facility, reservation, maintenance, calendar, QR, report, CSV, and audit access is filtered by building.
- Student/faculty account management is no longer available to Building Administrators.
- Reservation notifications are sent to the active Building Administrator assigned to the facility's building.
- Fresh-install schema files include `assigned_building` and building-aware facility-name uniqueness.

## Database migrations
Do not rerun migrations that are already applied.

1. `20261202_building_admin_assignments.sql`
   - Adds `users.assigned_building` and its unique index.
   - You previously confirmed this migration is already applied to your local database. Do not run it again locally.
   - Before applying it to production, check whether the column and index already exist. If they exist, skip it.

2. `20261202_building_facility_names.sql`
   - Changes the facility-name unique key from `(college_id, name)` to `(college_id, building, name)`.
   - This is needed so a college can have a facility with the same name in two different buildings.
   - Apply it once to each existing database where `uq_room_college_name` still exists and `uq_room_college_building_name` does not.
   - Check with `SHOW INDEX FROM rooms;` before running. Do not run it a second time.

`database/schema.sql` and `database/deploy-setup.sql` are for fresh database setup; do not execute them over an existing database.

## Administrator accounts
- Existing `college_admin` accounts with `assigned_building = NULL` are intentionally not auto-assigned.
- Create the intended Building Administrator accounts from System Administration after the application and required database migrations are ready.
- Each building assignment is unique. Deactivating an account does not release its building slot.
- New Building Administrator accounts have `college_id = NULL`; their facility ownership is determined by the selected college on each facility record.

## Applying the code
- Extract this ZIP over your existing project folder.
- Keep your existing `.env`, `.git`, and `node_modules`; they are intentionally not included in this ZIP.
- Do not replace your environment variables or database credentials.
- Test locally first. No production database changes were made as part of this update.

## Validation performed
- JavaScript syntax checks passed for the project source.
- Changed EJS templates passed compilation and sample rendering checks.
- Database integration tests were not run because this package was prepared without connecting to your local or production database.
