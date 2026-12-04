const express = require("express");
const crypto = require("crypto");
const db = require("../config/db");
const { requireAuth, requireRole } = require("../middleware/auth");
const { writeAudit } = require("../utils/audit");

const router = express.Router();
const TYPES = new Set(["Safety concern", "Accommodation request", "Confidential feedback"]);
const CATEGORIES = new Set([
  "Harassment or discrimination", "Personal safety concern", "Accessibility accommodation",
  "Lactation or caregiving accommodation", "Facility or space concern", "Other"
]);
const STATUSES = new Set(["Received", "Under Review", "Action Required", "Resolved", "Closed"]);

router.get("/support", requireAuth, async (req, res, next) => {
  try {
    const [reports] = await db.execute(
      `SELECT reference_no, report_type, category, status, created_at
       FROM gad_reports WHERE reporter_user_id = ? ORDER BY created_at DESC LIMIT 20`,
      [req.session.user.id]
    );
    res.render("support/index", { title: "Safe Space & Support", reports });
  } catch (err) { next(err); }
});

router.post("/support", requireAuth, async (req, res, next) => {
  try {
    const type = String(req.body.report_type || "").trim();
    const category = String(req.body.category || "").trim();
    const description = String(req.body.description || "").trim();
    const location = String(req.body.location || "").trim();
    const date = String(req.body.needed_date || "").trim();
    const anonymous = req.body.is_anonymous === "on";
    const contact = String(req.body.preferred_contact || "").trim();
    if (!TYPES.has(type) || !CATEGORIES.has(category)) {
      req.flash("error", "Select a valid report type and category.");
      return res.redirect("/support");
    }
    if (description.length < 20 || description.length > 5000) {
      req.flash("error", "Please provide a description between 20 and 5,000 characters.");
      return res.redirect("/support");
    }
    if (location.length > 180 || contact.length > 180) {
      req.flash("error", "Location and contact details must each be 180 characters or fewer.");
      return res.redirect("/support");
    }
    if (date && !/^\d{4}-\d{2}-\d{2}$/.test(date)) {
      req.flash("error", "Enter a valid date or leave the date blank.");
      return res.redirect("/support");
    }
    const reference = crypto.randomBytes(16).toString("hex");
    await db.execute(
      `INSERT INTO gad_reports
       (reference_no, reporter_user_id, report_type, category, incident_or_needed_date, location,
        description, is_anonymous, preferred_contact)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [reference, anonymous ? null : req.session.user.id, type, category, date || null,
       location || null, description, anonymous ? 1 : 0, anonymous ? null : (contact || null)]
    );
    // Audit only records that a submission occurred; it deliberately excludes report content.
    await writeAudit(db, {
      userId: req.session.user.id, action: "SUBMIT_GAD_REPORT", entityType: "gad_report",
      entityId: reference, details: `Submitted ${type}; confidential content excluded from audit log.`, req
    });
    req.flash("success", "Your confidential submission was received. Save the reference shown in the confirmation if you submitted anonymously: " + reference);
    res.redirect("/support");
  } catch (err) { next(err); }
});

// GAD review is a dedicated role, separate from System and Building Administration.
router.get("/gad-admin", requireRole("gad_reviewer"), async (req, res, next) => {
  try {
    const [reports] = await db.execute(
      `SELECT id, reference_no, report_type, category, is_anonymous, status, created_at,
              CASE WHEN is_anonymous = 1 THEN 'Anonymous' ELSE 'Identified submission' END AS identity_label
       FROM gad_reports
       ORDER BY FIELD(status,'Received','Under Review','Action Required','Resolved','Closed'),
                created_at DESC
       LIMIT 200`
    );
    res.set("Cache-Control", "no-store");
    res.render("gad-admin/index", {
      title: "GAD Submissions",
      reports,
      statuses: [...STATUSES]
    });
  } catch (err) { next(err); }
});

router.get("/gad-admin/:id", requireRole("gad_reviewer"), async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    if (!Number.isSafeInteger(id) || id < 1) {
      return res.status(404).render("errors/404", { title: "Not Found" });
    }
    const [rows] = await db.execute("SELECT * FROM gad_reports WHERE id = ? LIMIT 1", [id]);
    if (!rows.length) return res.status(404).render("errors/404", { title: "Not Found" });

    // Automatically record every opening of a confidential report.
    await db.execute(
      "INSERT INTO gad_access_logs (actor_user_id, report_id, action, ip_address) VALUES (?, ?, 'VIEW', ?)",
      [req.session.user.id, id, String(req.ip || "").slice(0, 64)]
    );

    res.set("Cache-Control", "no-store");
    res.render("gad-admin/detail", {
      title: "Confidential GAD Submission",
      report: rows[0],
      statuses: [...STATUSES]
    });
  } catch (err) { next(err); }
});

router.post("/gad-admin/:id/status", requireRole("gad_reviewer"), async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const status = String(req.body.status || "");
    const response = String(req.body.admin_response || "").trim();

    if (!Number.isSafeInteger(id) || id < 1 || !STATUSES.has(status) || response.length > 3000) {
      req.flash("error", "Choose a valid status. The response must be 3,000 characters or fewer.");
      return res.redirect("/gad-admin");
    }

    const [result] = await db.execute(
      `UPDATE gad_reports
       SET status = ?, admin_response = ?, reviewed_by = ?, reviewed_at = NOW()
       WHERE id = ?`,
      [status, response || null, req.session.user.id, id]
    );
    if (!result.affectedRows) {
      return res.status(404).render("errors/404", { title: "Not Found" });
    }

    // Record the status-change access event without copying confidential content.
    await db.execute(
      "INSERT INTO gad_access_logs (actor_user_id, report_id, action, ip_address) VALUES (?, ?, 'UPDATE_STATUS', ?)",
      [req.session.user.id, id, String(req.ip || "").slice(0, 64)]
    );
    await writeAudit(db, {
      userId: req.session.user.id,
      action: "UPDATE_GAD_REPORT_STATUS",
      entityType: "gad_report",
      entityId: id,
      details: `GAD Reviewer changed report status to ${status}; confidential response excluded.`,
      req
    });

    req.flash("success", "GAD submission status updated.");
    res.redirect(`/gad-admin/${id}`);
  } catch (err) { next(err); }
});

module.exports = router;
