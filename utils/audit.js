// Audit entries retain the facility's college_id where it is known. Building-admin
// audit views scope facility, reservation, and maintenance events through their room's
// assigned building; a building administrator account itself may have college_id NULL.
async function writeAudit(dbOrConnection, { userId = null, action, entityType, entityId = null, details = null, req = null, collegeId } = {}) {
  const ip = req ? String(req.ip || '').slice(0, 64) : null;
  const college = collegeId !== undefined ? collegeId : (req && req.session && req.session.user ? req.session.user.college_id : null);
  await dbOrConnection.execute(
    `INSERT INTO audit_logs (user_id, college_id, action, entity_type, entity_id, details, ip_address) VALUES (?, ?, ?, ?, ?, ?, ?)`,
    [userId, college ?? null, action, entityType, entityId, details, ip]
  );
}
module.exports = { writeAudit };
