// repositories/discount.repo.js
const { getPool, sql } = require('../config/db');

class DiscountRepository {
  // Lấy tất cả rules đang active (dùng khi tạo booking)
  async findActiveRules(branchId = null) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branchId', sql.Int, branchId || null)
      .query(`
        SELECT *
        FROM discount_rules
        WHERE is_active = 1
          AND (branch_id IS NULL OR @branchId IS NULL OR branch_id = @branchId)
        ORDER BY type, days_before DESC, min_nights DESC
      `);
    return result.recordset;
  }

  // Lấy tất cả rules (cho trang quản lý)
  async findAll() {
    const pool = await getPool();
    const result = await pool.request()
      .query(`
        SELECT dr.*, b.name AS branch_name
        FROM discount_rules dr
        LEFT JOIN branches b ON dr.branch_id = b.id
        ORDER BY dr.type, dr.is_active DESC, dr.days_before DESC, dr.min_nights DESC
      `);
    return result.recordset;
  }

  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query('SELECT * FROM discount_rules WHERE id = @id');
    return result.recordset[0];
  }

  async create(data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branch_id',         sql.Int,           data.branch_id || null)
      .input('type',              sql.VarChar(20),   data.type)
      .input('name',              sql.NVarChar(100), data.name)
      .input('days_before',       sql.Int,           data.days_before || null)
      .input('discount_pct',      sql.Decimal(5,2),  data.discount_pct || null)
      .input('min_nights',        sql.Int,           data.min_nights || null)
      .input('free_nights',       sql.Int,           data.free_nights || null)
      .input('night_discount_pct',sql.Decimal(5,2),  data.night_discount_pct || null)
      .input('is_active',         sql.Bit,           data.is_active !== false ? 1 : 0)
      .query(`
        INSERT INTO discount_rules
          (branch_id, type, name, days_before, discount_pct,
           min_nights, free_nights, night_discount_pct, is_active)
        OUTPUT INSERTED.*
        VALUES
          (@branch_id, @type, @name, @days_before, @discount_pct,
           @min_nights, @free_nights, @night_discount_pct, @is_active)
      `);
    return result.recordset[0];
  }

  async update(id, data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id',                sql.Int,           id)
      .input('name',              sql.NVarChar(100), data.name)
      .input('days_before',       sql.Int,           data.days_before || null)
      .input('discount_pct',      sql.Decimal(5,2),  data.discount_pct || null)
      .input('min_nights',        sql.Int,           data.min_nights || null)
      .input('free_nights',       sql.Int,           data.free_nights || null)
      .input('night_discount_pct',sql.Decimal(5,2),  data.night_discount_pct || null)
      .input('is_active',         sql.Bit,           data.is_active !== false ? 1 : 0)
      .query(`
        UPDATE discount_rules
        SET name               = @name,
            days_before        = @days_before,
            discount_pct       = @discount_pct,
            min_nights         = @min_nights,
            free_nights        = @free_nights,
            night_discount_pct = @night_discount_pct,
            is_active          = @is_active,
            updated_at         = SYSUTCDATETIME()
        OUTPUT INSERTED.*
        WHERE id = @id
      `);
    return result.recordset[0];
  }

  async delete(id) {
    const pool = await getPool();
    await pool.request()
      .input('id', sql.Int, id)
      .query('DELETE FROM discount_rules WHERE id = @id');
  }
}

module.exports = new DiscountRepository();