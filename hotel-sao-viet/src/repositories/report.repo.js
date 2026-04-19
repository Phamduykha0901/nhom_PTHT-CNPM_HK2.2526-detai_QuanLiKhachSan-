const { getPool, sql } = require('../config/db');

class ReportRepository {
  async getRevenue(branchId, from, to) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branchId', sql.Int, branchId)
      .input('from', sql.DateTime2, from)
      .input('to', sql.DateTime2, to)
      .query(`
        SELECT 
          FORMAT(CAST(i.created_at AS DATE), 'yyyy-MM-dd') as date,
          i.branch_id,
          b.name as branch_name,
          COUNT(i.id) as total_invoices,
          SUM(i.grand_total) as revenue,
          SUM(i.paid_amount) as collected
        FROM invoices i
        LEFT JOIN branches b ON i.branch_id = b.id
        WHERE i.is_deleted = 0 AND i.status = 1
          AND i.created_at BETWEEN @from AND @to
          AND (@branchId IS NULL OR i.branch_id = @branchId)
        GROUP BY CAST(i.created_at AS DATE), i.branch_id, b.name
        ORDER BY date ASC
      `);
    return result.recordset;
  }

  async getOccupancy(branchId) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branchId', sql.Int, branchId)
      .query(`
        SELECT 
          r.branch_id,
          b.name as branch_name,
          COUNT(r.id) as total_rooms,
          SUM(CASE WHEN r.status = 1 THEN 1 ELSE 0 END) as occupied,
          CAST(SUM(CASE WHEN r.status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(r.id) AS DECIMAL(5,2)) as occupancy_rate
        FROM rooms r
        LEFT JOIN branches b ON r.branch_id = b.id
        WHERE r.is_deleted = 0 AND r.is_active = 1
          AND (@branchId IS NULL OR r.branch_id = @branchId)
        GROUP BY r.branch_id, b.name
        ORDER BY b.name
      `);
    return result.recordset;
  }

  async getServiceRevenue(branchId, from, to) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branchId', sql.Int, branchId)
      .input('from', sql.DateTime2, from)
      .input('to', sql.DateTime2, to)
      .query(`
        SELECT 
          FORMAT(CAST(su.used_at AS DATE), 'yyyy-MM-dd') as date,
          r.branch_id,
          b.name as branch_name,
          SUM(su.quantity * su.unit_price) as service_revenue,
          COUNT(su.id) as total_usages
        FROM service_usages su
        JOIN booking_details bd ON su.booking_detail_id = bd.id
        JOIN rooms r ON bd.room_id = r.id
        LEFT JOIN branches b ON r.branch_id = b.id
        WHERE su.is_deleted = 0
          AND su.used_at BETWEEN @from AND @to
          AND (@branchId IS NULL OR r.branch_id = @branchId)
        GROUP BY CAST(su.used_at AS DATE), r.branch_id, b.name
        ORDER BY date ASC
      `);
    return result.recordset;
  }
}

module.exports = new ReportRepository();