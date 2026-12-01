const express = require("express");
const db = require("../config/db");
const { requireBuildingAdmin } = require("../middleware/college");

const router = express.Router();

// Building Administrators see only activity for facilities in their assigned building.
router.get("/dashboard", (req, res, next) => {
  const user = req.session.user;
  if (!user || user.role !== "college_admin") return next();

  requireBuildingAdmin(req, res, async (err) => {
    if (err) return next(err);
    try {
      const building = req.building.name;

      const [[counts]] = await db.execute(
        `SELECT SUM(r.status = 'Pending') AS pending, SUM(r.status = 'Approved') AS approved
         FROM reservations r JOIN rooms rm ON rm.id = r.room_id
         WHERE rm.building = ?`, [building]);

      const [[rooms]] = await db.execute(
        `SELECT COUNT(*) AS total, SUM(type = 'Room') AS regular_rooms, SUM(type = 'Laboratory') AS laboratories
         FROM rooms WHERE building = ?`, [building]);

      const [[users]] = await db.execute(
        `SELECT COUNT(DISTINCT u.id) AS total,
                COUNT(DISTINCT CASE WHEN u.role = 'student' THEN u.id END) AS students,
                COUNT(DISTINCT CASE WHEN u.role = 'faculty' THEN u.id END) AS faculty
         FROM users u
         JOIN reservations r ON r.user_id = u.id
         JOIN rooms rm ON rm.id = r.room_id
         WHERE u.status = 'Active' AND u.role IN ('student', 'faculty')
           AND rm.building = ?`,
        [building]);

      const [pending] = await db.execute(
        `SELECT r.id, r.reference_no, u.full_name, u.role, rm.name AS room_name,
                DATE_FORMAT(r.reservation_date, '%Y-%m-%d') AS reservation_date,
                TIME_FORMAT(r.start_time, '%H:%i') AS start_time,
                TIME_FORMAT(r.end_time, '%H:%i') AS end_time
         FROM reservations r
         JOIN users u ON u.id = r.user_id
         JOIN rooms rm ON rm.id = r.room_id
         WHERE rm.building = ? AND r.status = 'Pending'
         ORDER BY r.created_at ASC
         LIMIT 8`, [building]);

      res.render("admin/dashboard", { title: "Dashboard", counts, rooms, users, pending });
    } catch (e) { next(e); }
  });
});

module.exports = router;
