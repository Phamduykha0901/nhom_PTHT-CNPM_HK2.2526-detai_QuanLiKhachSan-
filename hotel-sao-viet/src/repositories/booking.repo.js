// repositories/booking.repo.js
const { getPool, sql } = require('../config/db');

// Lấy danh sách tất cả booking — có room_numbers, earliest_checkin, latest_checkout
const findAll = async () => {
  const pool = await getPool();
  const result = await pool.request()
    .query(`
      SELECT
        bg.id,
        bg.booking_no,
        bg.status,
        bg.total_amount,
        bg.discount_amount,
        bg.discount_note,
        bg.branch_id,
        bg.created_at,
        c.full_name  AS customer_name,
        STUFF((
          SELECT ', ' + r.room_number
          FROM booking_details bd2
          JOIN rooms r ON bd2.room_id = r.id
          WHERE bd2.booking_group_id = bg.id AND bd2.is_deleted = 0
          FOR XML PATH(''), TYPE
        ).value('.','NVARCHAR(MAX)'), 1, 2, '') AS room_numbers,
        MIN(bd.checkin_date)  AS earliest_checkin,
        MAX(bd.checkout_date) AS latest_checkout
      FROM booking_groups bg
      JOIN customers c        ON bg.primary_customer_id = c.id
      JOIN booking_details bd ON bg.id = bd.booking_group_id AND bd.is_deleted = 0
      WHERE bg.is_deleted = 0
      GROUP BY
        bg.id, bg.booking_no, bg.status, bg.total_amount, bg.discount_amount,
        bg.discount_note, bg.branch_id, bg.created_at, c.full_name
      ORDER BY bg.created_at DESC
    `);
  return result.recordset;
};

// Chi tiết một booking group
const findGroupById = async (id) => {
  const pool = await getPool();
  const result = await pool.request()
    .input('id', sql.Int, id)
    .query(`
      SELECT
        bg.id,
        bg.booking_no,
        bg.status,
        bg.total_amount,
        bg.discount_amount,
        bg.discount_note,
        bg.branch_id,
        bd.id            AS detail_id,
        bd.room_id,
        bd.status        AS detail_status,
        bd.checkin_date,
        bd.checkout_date,
        bd.actual_checkin,
        bd.actual_checkout,
        bd.room_rate,
        r.room_number,
        r.floor,
        rt.name          AS room_type_name,
        rt.base_price,
        rt.hourly_rate_first,
        rt.hourly_rate_extra
      FROM booking_groups bg
      JOIN booking_details bd ON bg.id  = bd.booking_group_id AND bd.is_deleted = 0
      JOIN rooms r             ON bd.room_id = r.id
      JOIN room_types rt       ON r.type_id  = rt.id
      WHERE bg.id = @id AND bg.is_deleted = 0
    `);
  return result.recordset;
};

const checkOverlap = async (roomId, checkin, checkout) => {
  const pool = await getPool();
  const result = await pool.request()
    .input('roomId',   sql.Int,       roomId)
    .input('checkin',  sql.DateTime2, checkin)
    .input('checkout', sql.DateTime2, checkout)
    .query(`
      SELECT id FROM booking_details
      WHERE room_id = @roomId
        AND status IN (1, 2)
        AND is_deleted = 0
        AND NOT (checkout_date <= @checkin OR checkin_date >= @checkout)
    `);
  return result.recordset.length > 0;
};

const createBookingTransaction = async (groupData, details) => {
  const pool = await getPool();
  const transaction = new sql.Transaction(pool);
  try {
    await transaction.begin();

    const groupRes = await transaction.request()
      .input('branch_id',       sql.Int,           groupData.branch_id)
      .input('customer_id',     sql.Int,           groupData.primary_customer_id)
      .input('booking_no',      sql.VarChar(50),   groupData.booking_no)
      .input('total',           sql.Decimal(15,2), groupData.total_amount)
      .input('discount_amount', sql.Decimal(15,2), groupData.discount_amount || 0)
      .input('discount_note',   sql.NVarChar(300), groupData.discount_note   || null)
      .query(`
        INSERT INTO booking_groups
          (branch_id, primary_customer_id, booking_no, status,
           total_amount, discount_amount, discount_note,
           is_deleted, created_at, updated_at)
        OUTPUT INSERTED.id
        VALUES
          (@branch_id, @customer_id, @booking_no, 0,
           @total, @discount_amount, @discount_note,
           0, SYSUTCDATETIME(), SYSUTCDATETIME())
      `);

    const bookingId = groupRes.recordset[0].id;

    for (const room of details) {
      await transaction.request()
        .input('group_id',    sql.Int,           bookingId)
        .input('room_id',     sql.Int,           room.room_id)
        .input('customer_id', sql.Int,           groupData.primary_customer_id)
        .input('checkin',     sql.DateTime2,     room.checkin_date)
        .input('checkout',    sql.DateTime2,     room.checkout_date)
        .input('rate',        sql.Decimal(15,2), room.room_rate)
        .query(`
          INSERT INTO booking_details
            (booking_group_id, room_id, customer_id,
             checkin_date, checkout_date, status, room_rate,
             number_of_guests, adult_count, child_count,
             version, is_deleted, created_at, updated_at)
          VALUES
            (@group_id, @room_id, @customer_id,
             @checkin, @checkout, 1, @rate,
             1, 1, 0,
             0, 0, SYSUTCDATETIME(), SYSUTCDATETIME())
        `);
    }

    await transaction.commit();
    return bookingId;
  } catch (err) {
    await transaction.rollback();
    throw err;
  }
};

module.exports = { findAll, findGroupById, checkOverlap, createBookingTransaction };