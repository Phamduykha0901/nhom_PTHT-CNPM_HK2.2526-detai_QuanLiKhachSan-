const { getPool, sql } = require('../config/db');

class AuthRepository {
  async updateLastLogin(userId) {
    const pool = await getPool();
    await pool.request()
      .input('id', sql.Int, userId)
      .query('UPDATE users SET last_login = GETDATE() WHERE id = @id');
  }
}

module.exports = new AuthRepository();