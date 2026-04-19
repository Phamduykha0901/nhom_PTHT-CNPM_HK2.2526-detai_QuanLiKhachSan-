const { getPool, sql } = require('../config/db');

class EmployeeRepository {
  async findAll({ branchId, isActive, role, search, offset, limit }) {
    const pool = await getPool();
    const query = `
      SELECT e.*, u.username, u.role, u.is_deleted as account_deleted,
             COUNT(*) OVER() as total_count
      FROM employees e
      LEFT JOIN users u ON e.id = u.employee_id
      WHERE e.is_deleted = 0
        AND (@branchId IS NULL OR e.branch_id = @branchId)
        AND (@isActive IS NULL OR e.is_active = @isActive)
        AND (@role IS NULL OR u.role = @role)
        AND (@search IS NULL OR e.full_name LIKE @searchLike OR e.employee_no LIKE @searchLike OR e.phone LIKE @searchLike)
      ORDER BY e.created_at DESC
      OFFSET @offset ROWS FETCH NEXT @limit ROWS ONLY
    `;
    const result = await pool.request()
      .input('branchId',   sql.Int,  branchId ?? null)
      .input('isActive',   sql.Bit,  isActive !== undefined ? isActive : null)
      .input('role',       sql.Int,  role ?? null)
      .input('search',     sql.NVarChar, search ?? null)
      .input('searchLike', sql.NVarChar, search ? `%${search}%` : null)
      .input('offset',     sql.Int,  offset)
      .input('limit',      sql.Int,  limit)
      .query(query);
    return result.recordset;
  }

  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query(`
        SELECT e.*, u.username, u.role, u.id as user_id
        FROM employees e
        LEFT JOIN users u ON e.id = u.employee_id
        WHERE e.id = @id AND e.is_deleted = 0
      `);
    return result.recordset[0] || null;
  }

  async checkExists(employeeNo, username, excludeEmpId = null) {
    const pool = await getPool();
    const result = await pool.request()
      .input('empNo', sql.VarChar, employeeNo)
      .input('user', sql.VarChar, username)
      .input('excludeEmpId', sql.Int, excludeEmpId)
      .query(`
        SELECT 
          (SELECT COUNT(1) FROM employees WHERE employee_no = @empNo AND is_deleted = 0 AND (@excludeEmpId IS NULL OR id <> @excludeEmpId)) as empExists,
          (SELECT COUNT(1) FROM users WHERE username = @user AND is_deleted = 0) as userExists
      `);
    return result.recordset[0];
  }

  async createEmployeeTransaction(empData, userData) {
    const pool = await getPool();
    const transaction = new sql.Transaction(pool);
    try {
      await transaction.begin();

      const empResult = await new sql.Request(transaction)
        .input('branch_id', sql.Int, empData.branch_id)
        .input('employee_no', sql.VarChar, empData.employee_no)
        .input('full_name', sql.NVarChar, empData.full_name)
        .input('phone', sql.VarChar, empData.phone)
        .input('email', sql.NVarChar, empData.email)
        .query(`
          INSERT INTO employees (branch_id, employee_no, full_name, phone, email)
          OUTPUT INSERTED.id
          VALUES (@branch_id, @employee_no, @full_name, @phone, @email)
        `);

      const employeeId = empResult.recordset[0].id;

      await new sql.Request(transaction)
        .input('employee_id', sql.Int, employeeId)
        .input('username', sql.VarChar, userData.username)
        .input('password_hash', sql.VarChar, userData.password_hash)
        .input('role', sql.TinyInt, userData.role)
        .query(`
          INSERT INTO users (employee_id, username, password_hash, role)
          VALUES (@employee_id, @username, @password_hash, @role)
        `);

      await transaction.commit();
      return employeeId;
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  }

  async updateEmployee(id, data) {
    const pool = await getPool();
    const transaction = new sql.Transaction(pool);
    try {
      await transaction.begin();

      // Cập nhật thông tin nhân viên
      await new sql.Request(transaction)
        .input('id', sql.Int, id)
        .input('full_name', sql.NVarChar, data.full_name)
        .input('phone', sql.VarChar, data.phone || null)
        .input('email', sql.NVarChar, data.email || null)
        .input('branch_id', sql.Int, data.branch_id)
        .input('is_active', sql.Bit, data.is_active !== undefined ? data.is_active : 1)
        .query(`
          UPDATE employees 
          SET full_name = @full_name, phone = @phone, email = @email,
              branch_id = @branch_id, is_active = @is_active,
              updated_at = SYSUTCDATETIME()
          WHERE id = @id AND is_deleted = 0
        `);

      // Cập nhật role của tài khoản
      if (data.role !== undefined) {
        await new sql.Request(transaction)
          .input('empId', sql.Int, id)
          .input('role', sql.TinyInt, data.role)
          .query(`
            UPDATE users SET role = @role, updated_at = SYSUTCDATETIME()
            WHERE employee_id = @empId AND is_deleted = 0
          `);
      }

      // Đổi mật khẩu nếu có
      if (data.password_hash) {
        await new sql.Request(transaction)
          .input('empId', sql.Int, id)
          .input('hash', sql.VarChar, data.password_hash)
          .query(`
            UPDATE users SET password_hash = @hash, updated_at = SYSUTCDATETIME()
            WHERE employee_id = @empId AND is_deleted = 0
          `);
      }

      await transaction.commit();
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  }

  // Xóa mềm nhân viên + vô hiệu hóa tài khoản đăng nhập
  async deleteEmployee(id) {
    const pool = await getPool();
    const transaction = new sql.Transaction(pool);
    try {
      await transaction.begin();

      // Xóa mềm nhân viên
      await new sql.Request(transaction)
        .input('id', sql.Int, id)
        .query(`
          UPDATE employees 
          SET is_deleted = 1, is_active = 0, updated_at = SYSUTCDATETIME()
          WHERE id = @id
        `);

      // Vô hiệu hóa tài khoản đăng nhập (xóa mềm)
      await new sql.Request(transaction)
        .input('empId', sql.Int, id)
        .query(`
          UPDATE users 
          SET is_deleted = 1, updated_at = SYSUTCDATETIME()
          WHERE employee_id = @empId
        `);

      await transaction.commit();
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  }
  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query('SELECT * FROM employees WHERE id = @id AND is_deleted = 0');
    return result.recordset[0];
  }

  async update(id, data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .input('fullName', sql.NVarChar, data.full_name)
      .input('phone', sql.VarChar, data.phone || null)
      .input('email', sql.NVarChar, data.email || null)
      .input('branch', sql.Int, data.branch_id)
      .input('isActive', sql.Bit, data.is_active ?? true)
      .query(`
      UPDATE employees
      SET full_name = @fullName, phone = @phone,
          email = @email, branch_id = @branch,
          is_active = @isActive,
          updated_at = SYSUTCDATETIME()
      OUTPUT INSERTED.*
      WHERE id = @id AND is_deleted = 0
    `);

    // Cập nhật role trong bảng users nếu có
    if (data.role !== undefined) {
      await pool.request()
        .input('empId', sql.Int, id)
        .input('role', sql.TinyInt, data.role)
        .query('UPDATE users SET role = @role WHERE employee_id = @empId');
    }
    return result.recordset[0];
  }
  async softDelete(id) {
    const pool = await getPool();
    const transaction = new sql.Transaction(pool);
    try {
      await transaction.begin();


      // 2. Xóa refresh_tokens (FK đến users)
      await new sql.Request(transaction)
        .input('id', sql.Int, id)
        .query('DELETE FROM refresh_tokens WHERE user_id IN (SELECT id FROM users WHERE employee_id = @id)');

      // 3. Xóa users
      await new sql.Request(transaction)
        .input('id', sql.Int, id)
        .query('DELETE FROM users WHERE employee_id = @id');

      // 4. Xóa employees
      await new sql.Request(transaction)
        .input('id', sql.Int, id)
        .query('DELETE FROM employees WHERE id = @id');

      await transaction.commit();
      return { message: 'Đã xóa nhân viên và tài khoản' };
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  }
}

module.exports = new EmployeeRepository();