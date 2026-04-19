const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const { getPool, sql } = require('../config/db');
const AppError = require('../utils/appError');

class AuthService {
  async login(username, password) {
    const pool = await getPool();
    
    const result = await pool.request()
      .input('username', sql.VarChar, username)
      .query(`
        SELECT u.id, u.username, u.password_hash, u.role, u.employee_id, e.branch_id, e.full_name 
        FROM users u
        JOIN employees e ON u.employee_id = e.id
        WHERE u.username = @username AND u.is_deleted = 0 AND u.is_active = 1
      `);

    const user = result.recordset[0];
    if (!user) throw new AppError('Tên đăng nhập hoặc mật khẩu không đúng', 401);

    const isMatch = (password === user.password_hash) || await bcrypt.compare(password, user.password_hash);
    if (!isMatch) throw new AppError('Tên đăng nhập hoặc mật khẩu không đúng', 401);

    const payload = { 
      id: user.id, 
      username: user.username, 
      role: user.role, 
      employee_id: user.employee_id, 
      branch_id: user.branch_id 
    };

    const accessToken = jwt.sign(payload, process.env.JWT_SECRET || 'access_secret_123', { expiresIn: '8h' });
    const refreshToken = jwt.sign({ id: user.id }, process.env.JWT_REFRESH_SECRET || 'refresh_secret_456', { expiresIn: '7d' });

    const tokenHash = await bcrypt.hash(refreshToken, 10);
    const expiresAt = new Date();
    expiresAt.setDate(expiresAt.getDate() + 7);

    await pool.request()
      .input('user_id', sql.Int, user.id)
      .input('token_hash', sql.VarChar, tokenHash)
      .input('expires_at', sql.DateTime2, expiresAt)
      .query(`
        INSERT INTO refresh_tokens (user_id, token_hash, expires_at)
        VALUES (@user_id, @token_hash, @expires_at)
      `);

    await pool.request()
      .input('id', sql.Int, user.id)
      .query('UPDATE users SET last_login = SYSUTCDATETIME() WHERE id = @id');

    return {
      accessToken,
      refreshToken,
      user: {
        id: user.id,
        username: user.username,
        role: user.role,
        full_name: user.full_name,
        branch_id: user.branch_id
      }
    };
  }

  async refresh(refreshToken) {
    try {
      const secret = process.env.JWT_REFRESH_SECRET || 'refresh_secret_456';
      const decoded = jwt.verify(refreshToken, secret);
      const pool = await getPool();

      const result = await pool.request()
        .input('user_id', sql.Int, decoded.id)
        .query(`SELECT * FROM refresh_tokens WHERE user_id = @user_id AND is_revoked = 0 AND expires_at > SYSUTCDATETIME()`);

      const tokens = result.recordset;
      let validToken = null;
      for (const t of tokens) {
        if (await bcrypt.compare(refreshToken, t.token_hash)) {
          validToken = t;
          break;
        }
      }

      if (!validToken) throw new AppError('Refresh token không hợp lệ', 401);

      const userResult = await pool.request()
        .input('id', sql.Int, decoded.id)
        .query('SELECT u.*, e.branch_id FROM users u JOIN employees e ON u.employee_id = e.id WHERE u.id = @id');
      
      const user = userResult.recordset[0];
      const newAccessToken = jwt.sign(
        { id: user.id, username: user.username, role: user.role, branch_id: user.branch_id },
        process.env.JWT_SECRET || 'access_secret_123',
        { expiresIn: '8h' }
      );

      return { accessToken: newAccessToken };
    } catch (err) {
      throw new AppError('Token không hợp lệ hoặc đã hết hạn', 401);
    }
  }

  async logout(refreshToken) {
    try {
      const secret = process.env.JWT_REFRESH_SECRET || 'refresh_secret_456';
      const decoded = jwt.verify(refreshToken, secret);
      const pool = await getPool();
      const result = await pool.request()
        .input('user_id', sql.Int, decoded.id)
        .query('SELECT * FROM refresh_tokens WHERE user_id = @user_id AND is_revoked = 0');

      for (const t of result.recordset) {
        if (await bcrypt.compare(refreshToken, t.token_hash)) {
          await pool.request().input('id', sql.Int, t.id).query('UPDATE refresh_tokens SET is_revoked = 1 WHERE id = @id');
          break;
        }
      }
    } catch (err) {}
  }
}

module.exports = new AuthService();