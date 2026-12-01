const db = require("../config/db");

// Building Administrators are internally retained as college_admin for compatibility,
// but authorization is based exclusively on their assigned building.
async function requireBuildingAdmin(req, res, next) {
  try {
    const [rows] = await db.execute(
      `SELECT id, role, status, assigned_building
       FROM users
       WHERE id = ? LIMIT 1`,
      [req.session.user.id]
    );
    const user = rows[0];

    if (!user || user.role !== "college_admin" || user.status !== "Active") {
      return req.session.destroy(() =>
        res.status(403).render("errors/403", { title: "Access Denied" })
      );
    }

    if (!user.assigned_building) {
      return res.status(403).render("errors/403", {
        title: "No Building Assigned",
        message: "Your Building Administrator account has not been assigned to a building. Please contact the System Administrator."
      });
    }

    req.building = { name: user.assigned_building };
    res.locals.adminBuilding = req.building;
    next();
  } catch (err) {
    next(err);
  }
}

// Backwards-compatible export name while all route imports are migrated.
module.exports = {
  requireBuildingAdmin,
  requireCollegeAdmin: requireBuildingAdmin
};
