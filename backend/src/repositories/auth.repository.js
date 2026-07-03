const pool = require("../config/database");

async function findUserByUsername(username) {

    const sql = `
        SELECT
            u.id,
            u.first_name,
            u.last_name,
            u.username,
            u.email,
            u.password_hash,
            r.id AS role_id,
            r.role_name,
            r.role_code
        FROM users u

        INNER JOIN user_roles ur
            ON ur.user_id = u.id

        INNER JOIN roles r
            ON r.id = ur.role_id

        WHERE u.username = ?
          AND u.is_active = 1
          AND u.is_deleted = 0
          AND r.is_active = 1
          AND r.is_deleted = 0

        LIMIT 1
    `;

    const [rows] = await pool.execute(sql, [username]);

    return rows[0] || null;
}

module.exports = {
    findUserByUsername
};