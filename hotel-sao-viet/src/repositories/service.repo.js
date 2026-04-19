const { getPool, sql } = require('../config/db');

class ServiceRepository {
  async findAll({ branchId, search }) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branchId', sql.Int, branchId)
      .input('search', sql.NVarChar, search)
      .query(`
        SELECT id, branch_id, code, name, price, unit, stock, is_active, is_deleted, created_at, updated_at
        FROM services 
        WHERE is_deleted = 0 
          AND (@branchId IS NULL OR branch_id = @branchId)
          AND (@search IS NULL OR name LIKE '%' + @search + '%')
        ORDER BY branch_id, name
      `);
    return result.recordset;
  }

  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query('SELECT * FROM services WHERE id = @id AND is_deleted = 0');
    return result.recordset[0];
  }

  //  Tạo dịch vụ
  async create(data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branch_id', sql.Int,           data.branch_id)
      .input('code',      sql.VarChar(30),   data.code)
      .input('name',      sql.NVarChar(150), data.name)
      .input('price',     sql.Decimal(15,2), data.price)
      .input('unit',      sql.NVarChar(50),  data.unit)
      .input('stock',     sql.Int,           data.stock ?? null)
      .query(`
        INSERT INTO services (branch_id, code, name, price, unit, stock, is_active, is_deleted)
        OUTPUT INSERTED.*
        VALUES (@branch_id, @code, @name, @price, @unit, @stock, 1, 0)
      `);
    return result.recordset[0];
  }

  //  Cập nhật dịch vụ
  async update(id, data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id',    sql.Int,           id)
      .input('code',  sql.VarChar(30),   data.code)
      .input('name',  sql.NVarChar(150), data.name)
      .input('price', sql.Decimal(15,2), data.price)
      .input('unit',  sql.NVarChar(50),  data.unit)
      .input('stock', sql.Int,           data.stock ?? null)
      .input('branch_id', sql.Int,       data.branch_id)
      .query(`
        UPDATE services
        SET code = @code, name = @name, price = @price,
            unit = @unit, branch_id = @branch_id, stock = @stock,
            updated_at = SYSUTCDATETIME()
        OUTPUT INSERTED.*
        WHERE id = @id AND is_deleted = 0
      `);
    return result.recordset[0];
  }

  // Xóa mềm dịch vụ
  async delete(id) {
    const pool = await getPool();
    await pool.request()
      .input('id', sql.Int, id)
      .query(`
        UPDATE services
        SET is_deleted = 1, updated_at = SYSUTCDATETIME()
        WHERE id = @id
      `);
  }

  async findBookingDetailById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query(`
        SELECT bd.id, bd.status, bd.booking_group_id, bd.room_id,
               r.room_number, bg.booking_no
        FROM booking_details bd
        JOIN booking_groups bg ON bd.booking_group_id = bg.id
        JOIN rooms r ON bd.room_id = r.id
        WHERE bd.id = @id AND bd.is_deleted = 0
      `);
    return result.recordset[0];
  }

  async addServiceUsage(data) {
    const pool = await getPool();

    // Kiểm tra và trừ tồn kho nếu có
    const stockCheck = await pool.request()
      .input('id', sql.Int, data.service_id)
      .query('SELECT stock FROM services WHERE id = @id AND is_deleted = 0');
    const svc = stockCheck.recordset[0];
    if (svc && svc.stock !== null) {
      if (svc.stock < data.quantity)
        throw new Error(`Tồn kho không đủ (còn ${svc.stock} ${data.unit || ''})`);
      await pool.request()
        .input('id',  sql.Int, data.service_id)
        .input('qty', sql.Int, data.quantity)
        .query('UPDATE services SET stock = stock - @qty WHERE id = @id');
    }

    const result = await pool.request()
      .input('booking_detail_id', sql.Int,          data.booking_detail_id)
      .input('service_id',        sql.Int,          data.service_id)
      .input('quantity',          sql.Int,          data.quantity)
      .input('unit_price',        sql.Decimal(15,2),data.unit_price)
      .query(`
        INSERT INTO service_usages (booking_detail_id, service_id, quantity, unit_price, used_at, is_deleted)
        OUTPUT INSERTED.*
        VALUES (@booking_detail_id, @service_id, @quantity, @unit_price, SYSUTCDATETIME(), 0)
      `);
    return result.recordset[0];
  }

  async addToBookingTotal(bookingGroupId, amount) {
    const pool = await getPool();
    await pool.request()
      .input('id',     sql.Int,          bookingGroupId)
      .input('amount', sql.Decimal(15,2),amount)
      .query(`
        UPDATE booking_groups
        SET total_amount = total_amount + @amount, updated_at = SYSUTCDATETIME()
        WHERE id = @id
      `);
  }

  async getServiceBill(bookingGroupId) {
    const pool = await getPool();
    const roomRes = await pool.request()
      .input('bgId', sql.Int, bookingGroupId)
      .query(`
        SELECT bd.id as detail_id, r.room_number,
               bd.room_rate, bd.checkin_date, bd.checkout_date,
               DATEDIFF(day, bd.checkin_date, bd.checkout_date) as nights
        FROM booking_details bd
        JOIN rooms r ON bd.room_id = r.id
        WHERE bd.booking_group_id = @bgId AND bd.is_deleted = 0
      `);
    const svcRes = await pool.request()
      .input('bgId', sql.Int, bookingGroupId)
      .query(`
        SELECT s.name as service_name, su.quantity, su.unit_price,
               su.quantity * su.unit_price as total_amount,
               su.used_at, r.room_number
        FROM service_usages su
        JOIN services s ON su.service_id = s.id
        JOIN booking_details bd ON su.booking_detail_id = bd.id
        JOIN rooms r ON bd.room_id = r.id
        WHERE bd.booking_group_id = @bgId AND su.is_deleted = 0
        ORDER BY su.used_at DESC
      `);
    const totalRes = await pool.request()
      .input('bgId', sql.Int, bookingGroupId)
      .query('SELECT booking_no, total_amount FROM booking_groups WHERE id = @bgId');
    return {
      booking_no:      totalRes.recordset[0]?.booking_no,
      total_amount:    totalRes.recordset[0]?.total_amount,
      room_charges:    roomRes.recordset,
      service_charges: svcRes.recordset
    };
  }
}

module.exports = new ServiceRepository();