# Building Directory Update

This update replaces the System Admin dashboard's College Directory / Add College section with a database-backed Building Directory / Add Building section.

## Database migration

Run once against the target database before starting this version:

```powershell
Get-Content .\database\migrations\20261202_buildings_table.sql -Raw | & "C:\xampp\mysql\bin\mysql.exe" -u root cspc_spacehub
```

The migration creates `buildings` and seeds the five current buildings if they are not already present:
- CCS Building
- Academic Building 1
- Academic Building 2
- Academic Building 3
- Green Building

It does not alter college ownership, room IDs, reservations, or QR tokens. Existing building assignments remain string-based and are preserved when a building is renamed through the System Admin dashboard.

## Dashboard behavior

- System Admin can add a building, rename a building, and reactivate an inactive building.
- A building cannot be deactivated while facilities or a Building Administrator are assigned to it.
- One Building Administrator account is allowed per building. An inactive administrator still occupies the slot.
- A new Building Administrator can only be created for an active building.
- College records remain in the database for facility ownership; the System Admin dashboard no longer presents Add College.

## Validation performed

- `node --check routes/systemAdmin.js`
- EJS compilation of `views/system-admin/dashboard.ejs`

Database integration tests were not run. Apply the migration locally first and test the dashboard before deploying.
