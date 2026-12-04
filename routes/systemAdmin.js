const express = require("express");
const bcrypt = require("bcryptjs");
const crypto = require("crypto");
const db = require("../config/db");
const { requireRole } = require("../middleware/auth");
const { writeAudit } = require("../utils/audit");
const { isAdminEmail, adminEmailMessage } = require("../utils/emailPolicy");

const router = express.Router();
router.use("/system-admin", requireRole("system_admin"));

function temporaryPassword() {
  const chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789";
  return Array.from(crypto.randomBytes(18), b => chars[b % chars.length]).join("");
}

async function loadDashboardData() {
  const [buildings] = await db.execute(`
    SELECT b.id, b.name, b.status, b.created_at,
           u.id AS administrator_id, u.assigned_building,
           u.school_id, u.full_name, u.email,
           u.status AS administrator_status, u.must_change_password,
           COUNT(DISTINCT r.id) AS facility_count
    FROM buildings b
    LEFT JOIN users u ON u.assigned_building = b.name AND u.role = 'college_admin'
    LEFT JOIN rooms r ON r.building = b.name
    GROUP BY b.id, b.name, b.status, b.created_at,
             u.id, u.assigned_building, u.school_id, u.full_name, u.email,
             u.status, u.must_change_password
    ORDER BY b.name
  `);
  const [gadReviewers] = await db.execute(`
    SELECT id, school_id, full_name, email, status, must_change_password
    FROM users
    WHERE role = 'gad_reviewer'
    ORDER BY full_name
  `);
  return { buildings, gadReviewers };
}

async function renderDashboard(req, res, options = {}) {
  const data = await loadDashboardData();
  res.set("Cache-Control", "no-store");
  return res.render("system-admin/dashboard", {
    title: "System Administration",
    buildings: data.buildings,
    gadReviewers: data.gadReviewers,
    resetResult: options.resetResult || null
  });
}

router.get("/system-admin", async (req, res, next) => {
  try { await renderDashboard(req, res); }
  catch (err) { next(err); }
});

// Add a building to the campus directory.
router.post("/system-admin/buildings", async (req, res, next) => {
  try {
    const name = String(req.body.name || "").trim().replace(/\s+/g, " ");
    if (name.length < 2 || name.length > 100) {
      req.flash("error", "Building name must be between 2 and 100 characters.");
      return res.redirect("/system-admin");
    }
    const [result] = await db.execute(
      "INSERT INTO buildings (name, status) VALUES (?, 'Active')", [name]
    );
    await writeAudit(db, {
      userId: req.session.user.id, action: "CREATE_BUILDING",
      entityType: "building", entityId: result.insertId,
      details: `Added building ${name}`, req
    });
    req.flash("success", `${name} added to the building directory.`);
    res.redirect("/system-admin");
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY") {
      req.flash("error", "That building name is already registered.");
      return res.redirect("/system-admin");
    }
    next(err);
  }
});

// Rename a building and keep its facilities and administrator assignment linked.
router.post("/system-admin/buildings/:id/rename", async (req, res, next) => {
  const connection = await db.getConnection();
  try {
    const id = Number(req.params.id);
    const name = String(req.body.name || "").trim().replace(/\s+/g, " ");
    if (!Number.isInteger(id) || id <= 0 || name.length < 2 || name.length > 100) {
      req.flash("error", "Enter a valid building name.");
      return res.redirect("/system-admin");
    }
    await connection.beginTransaction();
    const [rows] = await connection.execute("SELECT id, name FROM buildings WHERE id = ? FOR UPDATE", [id]);
    if (!rows.length) throw Object.assign(new Error("Building not found."), { code: "BUILDING_NOT_FOUND" });
    const oldName = rows[0].name;
    if (oldName !== name) {
      await connection.execute("UPDATE buildings SET name = ? WHERE id = ?", [name, id]);
      await connection.execute("UPDATE rooms SET building = ? WHERE building = ?", [name, oldName]);
      await connection.execute("UPDATE users SET assigned_building = ? WHERE assigned_building = ?", [name, oldName]);
    }
    await connection.commit();
    await writeAudit(db, {
      userId: req.session.user.id, action: "RENAME_BUILDING",
      entityType: "building", entityId: id,
      details: `Renamed building ${oldName} to ${name}`, req
    });
    req.flash("success", "Building name updated. Existing facilities and administrator assignment were retained.");
    res.redirect("/system-admin");
  } catch (err) {
    try { await connection.rollback(); } catch (_) {}
    if (err.code === "ER_DUP_ENTRY") {
      req.flash("error", "That building name is already in use.");
      return res.redirect("/system-admin");
    }
    if (err.code === "BUILDING_NOT_FOUND") {
      req.flash("error", err.message);
      return res.redirect("/system-admin");
    }
    next(err);
  } finally { connection.release(); }
});

// Deactivation is allowed only when no facilities or administrator are assigned.
router.post("/system-admin/buildings/:id/status", async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const status = String(req.body.status || "");
    if (!Number.isInteger(id) || id <= 0 || !["Active", "Inactive"].includes(status)) {
      req.flash("error", "Invalid building or status.");
      return res.redirect("/system-admin");
    }
    const [rows] = await db.execute("SELECT id, name FROM buildings WHERE id = ? LIMIT 1", [id]);
    if (!rows.length) {
      req.flash("error", "Building not found.");
      return res.redirect("/system-admin");
    }
    const building = rows[0];
    if (status === "Inactive") {
      const [[usage]] = await db.execute(`
        SELECT
          (SELECT COUNT(*) FROM rooms WHERE building = ?) AS facilities,
          (SELECT COUNT(*) FROM users WHERE assigned_building = ? AND role = 'college_admin') AS administrators
      `, [building.name, building.name]);
      if (Number(usage.facilities) || Number(usage.administrators)) {
        req.flash("error", "This building cannot be deactivated while it has facilities or an assigned administrator. Reassign or remove those records first.");
        return res.redirect("/system-admin");
      }
    }
    await db.execute("UPDATE buildings SET status = ? WHERE id = ?", [status, id]);
    await writeAudit(db, {
      userId: req.session.user.id, action: "CHANGE_BUILDING_STATUS",
      entityType: "building", entityId: id,
      details: `Changed ${building.name} status to ${status}`, req
    });
    req.flash("success", `${building.name} is now ${status}.`);
    res.redirect("/system-admin");
  } catch (err) { next(err); }
});

// Create exactly one Building Administrator for an active building.
router.post("/system-admin/buildings/:buildingId/admin", async (req, res, next) => {
  try {
    const buildingId = Number(req.params.buildingId);
    const schoolId = String(req.body.school_id || "").trim();
    const fullName = String(req.body.full_name || "").trim();
    const email = String(req.body.email || "").trim().toLowerCase();
    if (!Number.isInteger(buildingId) || buildingId <= 0 || !/^[A-Za-z0-9_-]{2,30}$/.test(schoolId) ||
        fullName.length < 2 || fullName.length > 150 || !isAdminEmail(email)) {
      req.flash("error", !isAdminEmail(email) ? adminEmailMessage() : "Please enter valid Building Administrator details.");
      return res.redirect("/system-admin");
    }
    const [buildingRows] = await db.execute(
      "SELECT id, name FROM buildings WHERE id = ? AND status = 'Active' LIMIT 1", [buildingId]
    );
    if (!buildingRows.length) {
      req.flash("error", "Select an active building before creating its administrator.");
      return res.redirect("/system-admin");
    }
    const building = buildingRows[0];
    const [existing] = await db.execute("SELECT id FROM users WHERE assigned_building = ? LIMIT 1", [building.name]);
    if (existing.length) {
      req.flash("error", `${building.name} already has an administrator account. Inactive accounts still occupy the slot.`);
      return res.redirect("/system-admin");
    }
    const password = temporaryPassword();
    const passwordHash = await bcrypt.hash(password, 12);
    const [result] = await db.execute(`
      INSERT INTO users
        (school_id, full_name, email, password_hash, role, status, must_change_password, college_id, assigned_building)
      VALUES (?, ?, ?, ?, 'college_admin', 'Active', TRUE, NULL, ?)
    `, [schoolId, fullName, email, passwordHash, building.name]);
    await writeAudit(db, {
      userId: req.session.user.id, action: "CREATE_BUILDING_ADMIN",
      entityType: "user", entityId: result.insertId,
      details: `Created Building Administrator for ${building.name}`, req
    });
    await renderDashboard(req, res, {
      resetResult: { notice: `Building Administrator created for ${building.name}`, full_name: fullName, school_id: schoolId, password }
    });
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY") {
      req.flash("error", "The school ID, email, or building assignment is already in use.");
      return res.redirect("/system-admin");
    }
    next(err);
  }
});

router.post("/system-admin/admins/:id/status", async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const status = String(req.body.status || "");
    if (!Number.isInteger(id) || id <= 0 || !["Active", "Inactive"].includes(status)) {
      req.flash("error", "Invalid administrator or account status.");
      return res.redirect("/system-admin");
    }
    const [rows] = await db.execute("SELECT id, assigned_building, role FROM users WHERE id = ? LIMIT 1", [id]);
    if (!rows.length || rows[0].role !== "college_admin" || !rows[0].assigned_building) {
      req.flash("error", "Building Administrator account not found.");
      return res.redirect("/system-admin");
    }
    await db.execute("UPDATE users SET status = ? WHERE id = ?", [status, id]);
    await writeAudit(db, { userId: req.session.user.id, action: "CHANGE_BUILDING_ADMIN_STATUS", entityType: "user", entityId: id, details: `Changed ${rows[0].assigned_building} Building Administrator status to ${status}`, req });
    req.flash("success", `${rows[0].assigned_building} administrator account is now ${status}.`);
    res.redirect("/system-admin");
  } catch (err) { next(err); }
});

router.post("/system-admin/admins/:id/reset-password", async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    if (!Number.isInteger(id) || id <= 0) {
      req.flash("error", "Invalid administrator account.");
      return res.redirect("/system-admin");
    }
    const [rows] = await db.execute("SELECT id, school_id, full_name, assigned_building, role FROM users WHERE id = ? LIMIT 1", [id]);
    const admin = rows[0];
    if (!admin || admin.role !== "college_admin" || !admin.assigned_building) {
      req.flash("error", "Building Administrator account not found.");
      return res.redirect("/system-admin");
    }
    const password = temporaryPassword();
    const passwordHash = await bcrypt.hash(password, 12);
    await db.execute("UPDATE users SET password_hash = ?, must_change_password = TRUE WHERE id = ?", [passwordHash, id]);
    try { await db.execute("DELETE FROM sessions WHERE data LIKE ?", [`%\"user\":{\"id\":${id},%`]); }
    catch (sessionErr) { console.error("Could not clear sessions after administrator password reset:", sessionErr.code || sessionErr.message); }
    await writeAudit(db, { userId: req.session.user.id, action: "RESET_BUILDING_ADMIN_PASSWORD", entityType: "user", entityId: id, details: `Reset password for ${admin.assigned_building} Building Administrator`, req });
    await renderDashboard(req, res, { resetResult: { notice: `Temporary password for ${admin.assigned_building}`, full_name: admin.full_name, school_id: admin.school_id, password } });
  } catch (err) { next(err); }
});


// Create a dedicated GAD Reviewer account. Public registration cannot assign this role.
router.post("/system-admin/gad-reviewers", async (req, res, next) => {
  try {
    const schoolId = String(req.body.school_id || "").trim();
    const fullName = String(req.body.full_name || "").trim().replace(/\\s+/g, " ");
    const email = String(req.body.email || "").trim().toLowerCase();

    if (!/^[A-Za-z0-9_-]{2,30}$/.test(schoolId) ||
        fullName.length < 2 || fullName.length > 150 || !isAdminEmail(email)) {
      req.flash("error", !isAdminEmail(email)
        ? adminEmailMessage()
        : "Enter a valid School ID and reviewer name.");
      return res.redirect("/system-admin");
    }

    const password = temporaryPassword();
    const passwordHash = await bcrypt.hash(password, 12);
    const [result] = await db.execute(`
      INSERT INTO users
        (school_id, full_name, email, password_hash, role, status,
         must_change_password, college_id, assigned_building)
      VALUES (?, ?, ?, ?, 'gad_reviewer', 'Active', TRUE, NULL, NULL)
    `, [schoolId, fullName, email, passwordHash]);

    await writeAudit(db, {
      userId: req.session.user.id,
      action: "CREATE_GAD_REVIEWER",
      entityType: "user",
      entityId: result.insertId,
      details: `Created Authorized GAD Reviewer account for ${fullName}`,
      req
    });

    await renderDashboard(req, res, {
      resetResult: {
        notice: "Authorized GAD Reviewer account created",
        full_name: fullName,
        school_id: schoolId,
        password
      }
    });
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY") {
      req.flash("error", "That School ID or email is already registered.");
      return res.redirect("/system-admin");
    }
    next(err);
  }
});

// Activate or deactivate a GAD Reviewer. Deactivation takes effect on the next request.
router.post("/system-admin/gad-reviewers/:id/status", async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const status = String(req.body.status || "");
    if (!Number.isInteger(id) || id <= 0 || !["Active", "Inactive"].includes(status)) {
      req.flash("error", "Invalid GAD Reviewer account or status.");
      return res.redirect("/system-admin");
    }

    const [rows] = await db.execute(
      "SELECT id, full_name, role FROM users WHERE id = ? LIMIT 1", [id]
    );
    if (!rows.length || rows[0].role !== "gad_reviewer") {
      req.flash("error", "GAD Reviewer account not found.");
      return res.redirect("/system-admin");
    }

    await db.execute("UPDATE users SET status = ? WHERE id = ?", [status, id]);
    if (status === "Inactive") {
      try {
        await db.execute("DELETE FROM sessions WHERE data LIKE ?", [`%\"user\":{\"id\":${id},%`]);
      } catch (sessionErr) {
        console.error("Could not clear GAD Reviewer sessions:", sessionErr.code || sessionErr.message);
      }
    }

    await writeAudit(db, {
      userId: req.session.user.id,
      action: "CHANGE_GAD_REVIEWER_STATUS",
      entityType: "user",
      entityId: id,
      details: `Changed GAD Reviewer ${rows[0].full_name} status to ${status}`,
      req
    });
    req.flash("success", `GAD Reviewer account is now ${status}.`);
    res.redirect("/system-admin");
  } catch (err) { next(err); }
});

// Reset a GAD Reviewer's password and require a change at next login.
router.post("/system-admin/gad-reviewers/:id/reset-password", async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    if (!Number.isInteger(id) || id <= 0) {
      req.flash("error", "Invalid GAD Reviewer account.");
      return res.redirect("/system-admin");
    }

    const [rows] = await db.execute(
      "SELECT id, school_id, full_name, role FROM users WHERE id = ? LIMIT 1", [id]
    );
    const reviewer = rows[0];
    if (!reviewer || reviewer.role !== "gad_reviewer") {
      req.flash("error", "GAD Reviewer account not found.");
      return res.redirect("/system-admin");
    }

    const password = temporaryPassword();
    const passwordHash = await bcrypt.hash(password, 12);
    await db.execute(
      "UPDATE users SET password_hash = ?, must_change_password = TRUE WHERE id = ?",
      [passwordHash, id]
    );
    try {
      await db.execute("DELETE FROM sessions WHERE data LIKE ?", [`%\"user\":{\"id\":${id},%`]);
    } catch (sessionErr) {
      console.error("Could not clear GAD Reviewer sessions after reset:", sessionErr.code || sessionErr.message);
    }

    await writeAudit(db, {
      userId: req.session.user.id,
      action: "RESET_GAD_REVIEWER_PASSWORD",
      entityType: "user",
      entityId: id,
      details: `Reset password for GAD Reviewer ${reviewer.full_name}`,
      req
    });

    await renderDashboard(req, res, {
      resetResult: {
        notice: `Temporary password for GAD Reviewer ${reviewer.full_name}`,
        full_name: reviewer.full_name,
        school_id: reviewer.school_id,
        password
      }
    });
  } catch (err) { next(err); }
});

module.exports = router;
