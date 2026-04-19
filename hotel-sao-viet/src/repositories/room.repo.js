const { getPool, sql } = require('../config/db');

class RoomRepository {

  async findAll({ branchId, status, floor, typeId, bedType, priceMin, priceMax, offset, limit }) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branchId', sql.Int,         branchId  ?? null)
      .input('status',   sql.Int,         status    ?? null)
      .input('floor',    sql.Int,         floor     ?? null)
      .input('typeId',   sql.Int,         typeId    ?? null)
      .input('bedType',  sql.VarChar(30), bedType   || null)
      .input('priceMin', sql.Decimal(15,2), priceMin ?? null)
      .input('priceMax', sql.Decimal(15,2), priceMax ?? null)
      .input('offset',   sql.Int,         offset)
      .input('limit',    sql.Int,         limit)
      .query(`
        SELECT
          r.id, r.branch_id, r.type_id, r.room_number, r.floor,
          r.status, r.version, r.description, r.is_active, r.is_deleted,
          r.created_at, r.updated_at,
          rt.name           AS room_type_name,
          rt.base_price,
          rt.hourly_rate_first,
          rt.hourly_rate_extra,
          rt.bed_type,
          rt.bed_count,
          rt.max_occupancy,
          COUNT(*) OVER()   AS total_count
        FROM rooms r
        LEFT JOIN room_types rt ON r.type_id = rt.id
        WHERE r.is_deleted = 0
          AND (@branchId IS NULL OR r.branch_id = @branchId)
          AND (@status   IS NULL OR r.status    = @status)
          AND (@floor    IS NULL OR r.floor     = @floor)
          AND (@typeId   IS NULL OR r.type_id   = @typeId)
          AND (@bedType  IS NULL OR rt.bed_type = @bedType)
          AND (@priceMin IS NULL OR rt.base_price >= @priceMin)
          AND (@priceMax IS NULL OR rt.base_price <= @priceMax)
        ORDER BY r.branch_id, r.floor, r.room_number
        OFFSET @offset ROWS FETCH NEXT @limit ROWS ONLY
      `);
    return result.recordset;
  }

  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query(`
        SELECT
          r.*,
          rt.base_price,
          rt.name          AS room_type_name,
          rt.hourly_rate_first,
          rt.hourly_rate_extra,
          rt.bed_type,
          rt.bed_count,
          rt.max_occupancy
        FROM rooms r
        LEFT JOIN room_types rt ON r.type_id = rt.id
        WHERE r.id = @id AND r.is_deleted = 0
      `);
    return result.recordset[0];
  }

  // Optimistic locking — trả về 0 nếu conflict, 1 nếu ok
  async updateStatus(id, newStatus, currentVersion) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id',      sql.Int, id)
      .input('status',  sql.Int, newStatus)
      .input('version', sql.Int, currentVersion)
      .query(`
        UPDATE rooms
        SET status = @status, version = version + 1, updated_at = SYSUTCDATETIME()
        WHERE id = @id AND version = @version AND is_deleted = 0
      `);
    return result.rowsAffected[0];
  }

  async findAvailable({ branchId, typeId, checkinDate, checkoutDate }) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branchId', sql.Int,       branchId    || null)
      .input('typeId',   sql.Int,       typeId      || null)
      .input('checkin',  sql.DateTime2, checkinDate  || null)
      .input('checkout', sql.DateTime2, checkoutDate || null)
      .query(`
        SELECT
          r.id, r.branch_id, r.type_id, r.room_number, r.floor,
          r.status, r.description,
          rt.name           AS room_type_name,
          rt.base_price,
          rt.hourly_rate_first,
          rt.hourly_rate_extra,
          rt.bed_type,
          rt.bed_count,
          rt.max_occupancy
        FROM rooms r
        LEFT JOIN room_types rt ON r.type_id = rt.id
        WHERE r.is_deleted = 0 AND r.is_active = 1 AND r.status = 0
          AND (@branchId IS NULL OR r.branch_id = @branchId)
          AND (@typeId   IS NULL OR r.type_id   = @typeId)
          AND (
            @checkin  IS NULL OR @checkout IS NULL OR
            r.id NOT IN (
              SELECT bd.room_id
              FROM booking_details bd
              WHERE bd.is_deleted = 0
                AND bd.status IN (1, 2)
                AND NOT (bd.checkout_date <= @checkin OR bd.checkin_date >= @checkout)
            )
          )
        ORDER BY r.branch_id, r.floor, r.room_number
      `);
    return result.recordset;
  }

  async createType(data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branch_id',        sql.Int,           data.branch_id)
      .input('code',             sql.VarChar(30),   data.code)
      .input('name',             sql.NVarChar(100), data.name)
      .input('base_price',       sql.Decimal(15,2), data.base_price)
      .input('max_occupancy',    sql.TinyInt,       data.max_occupancy    || 2)
      .input('description',      sql.NVarChar(500), data.description      || null)
      .input('hourly_rate_first',sql.Decimal(15,2), data.hourly_rate_first || 0)
      .input('hourly_rate_extra',sql.Decimal(15,2), data.hourly_rate_extra || 0)
      .input('bed_type',         sql.VarChar(30),   data.bed_type         || 'double')
      .input('bed_count',        sql.TinyInt,       data.bed_count        || 1)
      .query(`
        INSERT INTO room_types (
          branch_id, code, name, base_price, max_occupancy, description,
          hourly_rate_first, hourly_rate_extra, bed_type, bed_count
        )
        OUTPUT INSERTED.*
        VALUES (
          @branch_id, @code, @name, @base_price, @max_occupancy, @description,
          @hourly_rate_first, @hourly_rate_extra, @bed_type, @bed_count
        )
      `);
    return result.recordset[0];
  }

  async findAllTypes() {
    const pool = await getPool();
    const result = await pool.request()
      .query(`
        SELECT
          rt.*,
          b.name AS branch_name
        FROM room_types rt
        LEFT JOIN branches b ON rt.branch_id = b.id
        WHERE rt.is_deleted = 0 AND rt.is_active = 1
        ORDER BY rt.branch_id, rt.name
      `);
    return result.recordset;
  }

  async create(data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('branch_id',   sql.Int,          data.branch_id)
      .input('type_id',     sql.Int,          data.type_id)
      .input('room_number', sql.NVarChar(20), data.room_number)
      .input('floor',       sql.TinyInt,      data.floor       || 1)
      .input('description', sql.NVarChar(500),data.description || null)
      .query(`
        INSERT INTO rooms
          (branch_id, type_id, room_number, floor, status, version, description, is_active, is_deleted)
        OUTPUT INSERTED.*
        VALUES
          (@branch_id, @type_id, @room_number, @floor, 0, 0, @description, 1, 0)
      `);
    return result.recordset[0];
  }

  async update(id, data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id',          sql.Int,          id)
      .input('type_id',     sql.Int,          data.type_id)
      .input('room_number', sql.NVarChar(20), data.room_number)
      .input('floor',       sql.TinyInt,      data.floor)
      .input('description', sql.NVarChar(500),data.description || null)
      .query(`
        UPDATE rooms
        SET type_id      = @type_id,
            room_number  = @room_number,
            floor        = @floor,
            description  = @description,
            updated_at   = SYSUTCDATETIME()
        OUTPUT INSERTED.*
        WHERE id = @id AND is_deleted = 0
      `);
    return result.recordset[0];
  }
}

module.exports = new RoomRepository();