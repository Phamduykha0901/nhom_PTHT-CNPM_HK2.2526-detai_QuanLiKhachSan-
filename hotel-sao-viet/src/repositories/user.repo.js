const { getPool, sql } = require('../config/db');

class UserRepository {
  async findByUsername(username) {
    const pool = await getPool();
    const result = await pool.request()
      .input('username', sql.VarChar, username)
      .query('SELECT id, username, password_hash, role, employee_id FROM users WHERE username = @username AND is_deleted = 0');
    return result.recordset[0];
  }

  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query('SELECT id, username, role FROM users WHERE id = @id');
    return result.recordset[0];
  }

  async findAll() {
    const pool = await getPool();
    return (await pool.request().query('SELECT id, username, role FROM users WHERE is_deleted = 0')).recordset;
  }
}

module.exports = new UserRepository();