// services/booking.service.js
const bookingRepo = require('../repositories/booking.repo');
const roomRepo = require('../repositories/room.repo');
const discountRepo = require('../repositories/discount.repo');
const { calcBookingDiscount } = require('../utils/discount');
const { getPool, sql } = require('../config/db');
const AppError = require('../utils/appError');

const getAllBookings = async () => {
  return await bookingRepo.findAll();
};

// ── Tính tiền theo giờ (thuần giờ, < 24h) ─────────────────────────────────
// Giờ đầu cố định, từ giờ 2 trở đi tính hourlyExtra
// Phần lẻ >= 30 phút tính thêm 1 giờ
function calcHourlyAmount(checkinTime, checkoutTime, hourlyFirst, hourlyExtra) {
  const diffMinutes = (checkoutTime - checkinTime) / 60000;
  if (diffMinutes <= 0) return hourlyFirst;
  let total = hourlyFirst;
  const remainingMinutes = diffMinutes - 60;
  if (remainingMinutes > 0) {
    const fullHours = Math.floor(remainingMinutes / 60);
    const leftover  = remainingMinutes % 60;
    const extraHours = leftover >= 30 ? fullHours + 1 : fullHours;
    total += extraHours * hourlyExtra;
  }
  return total;
}

// ── Tính tiền theo đêm + xử lý lố giờ ────────────────────────────────────
// Quy tắc lố giờ (giờ dư sau số đêm nguyên):
//   ≤ 3 tiếng → +30% giá đêm
//   ≤ 6 tiếng → +50% giá đêm
//   > 6 tiếng → +100% giá đêm (= 1 đêm thêm)
function calcNightlyAmount(checkinTime, checkoutTime, basePrice) {
  const diffMs    = checkoutTime - checkinTime;
  const nights    = Math.floor(diffMs / 86400000);       // đêm nguyên (floor)
  const leftoverH = (diffMs % 86400000) / 3600000;       // giờ lẻ còn dư

  let total = nights * basePrice;
  let overNote = '';

  if (leftoverH > 0 && leftoverH <= 3) {
    total    += basePrice * 0.30;
    overNote  = `lố ${leftoverH % 1 === 0 ? leftoverH : leftoverH.toFixed(1)}h (+30%)`;
  } else if (leftoverH > 3 && leftoverH <= 6) {
    total    += basePrice * 0.50;
    overNote  = `lố ${leftoverH.toFixed(1)}h (+50%)`;
  } else if (leftoverH > 6) {
    total    += basePrice;
    overNote  = `lố ${leftoverH.toFixed(1)}h (+1 đêm)`;
  }

  return { total, nights, leftoverH, overNote };
}

const createBooking = async (data) => {
  const { rooms, branch_id, primary_customer_id } = data;
  if (!rooms || rooms.length === 0) throw new AppError('Danh sách phòng trống', 400);
  if (!branch_id)            throw new AppError('Thiếu branch_id', 400);
  if (!primary_customer_id)  throw new AppError('Thiếu primary_customer_id', 400);

  let total_amount = 0;
  const processedDetails = [];

  for (const item of rooms) {
    const room = await roomRepo.findById(item.room_id);
    if (!room) throw new AppError(`Phòng ID ${item.room_id} không tồn tại`, 404);

    const isOverlap = await bookingRepo.checkOverlap(item.room_id, item.checkin_date, item.checkout_date);
    if (isOverlap) throw new AppError(`Phòng ${room.room_number} đã được đặt trong khoảng thời gian này`, 400);

    const checkin  = new Date(item.checkin_date);
    const checkout = new Date(item.checkout_date);
    const diffMs   = checkout - checkin;
    const diffHours = diffMs / 3600000;

    let roomTotal = 0;
    let isHourly  = false;

    if (room.hourly_rate_first > 0 && diffHours < 24) {
      // Thuần theo giờ (dưới 24h, có giá giờ)
      roomTotal = calcHourlyAmount(checkin, checkout, room.hourly_rate_first, room.hourly_rate_extra || 0);
      isHourly  = true;
    } else {
      // Theo đêm + xử lý lố giờ
      const { total } = calcNightlyAmount(checkin, checkout, room.base_price || 0);
      roomTotal = total;
    }

    total_amount += roomTotal;
    processedDetails.push({
      ...item,
      room_rate:   roomTotal,
      room_number: room.room_number,
      base_price:  room.base_price || 0,
      isHourly
    });
  }

  // ── Tính giảm giá ─────────────────────────────────────────────────────
  let discount_amount = 0;
  let discount_note   = '';

  try {
    const rules = await discountRepo.findActiveRules(branch_id);
    if (rules.length > 0) {
      const bookingDate = new Date();
      const result = calcBookingDiscount({ rooms: processedDetails, bookingDate, rules });
      discount_amount = result.discountAmount;
      discount_note   = result.discountNote;

      result.details.forEach((d, i) => {
        processedDetails[i].room_rate = d.final_rate;
        processedDetails[i].discount  = d.discount;
      });
      total_amount = processedDetails.reduce((s, r) => s + r.room_rate, 0);
    }
  } catch (err) {
    console.warn('[Discount] Lỗi tính giảm giá:', err.message);
  }
  // ──────────────────────────────────────────────────────────────────────

  const booking_no = `BK-${Date.now()}`;
  const bookingId  = await bookingRepo.createBookingTransaction(
    { ...data, booking_no, total_amount, discount_amount, discount_note },
    processedDetails
  );

  return { bookingId, booking_no, total_amount, discount_amount, discount_note };
};

const checkIn = async (groupId) => {
  const records = await bookingRepo.findGroupById(groupId);
  if (!records || records.length === 0) throw new AppError('Không tìm thấy đơn đặt phòng', 404);
  if (records[0].status === 2) throw new AppError('Đơn này đã được check-in', 400);
  if (records[0].status === 3) throw new AppError('Đơn này đã trả phòng', 400);
  if (records[0].status === 4) throw new AppError('Đơn này đã thanh toán', 400);

  const pool = await getPool();
  const transaction = new sql.Transaction(pool);
  try {
    await transaction.begin();
    await new sql.Request(transaction)
      .input('id', sql.Int, groupId)
      .query('UPDATE booking_groups SET status = 2, updated_at = SYSUTCDATETIME() WHERE id = @id');

    for (const item of records) {
      await new sql.Request(transaction)
        .input('bdId', sql.Int, item.detail_id)
        .input('rId',  sql.Int, item.room_id)
        .query(`
          UPDATE booking_details
            SET status = 2, actual_checkin = SYSUTCDATETIME(), updated_at = SYSUTCDATETIME()
          WHERE id = @bdId;
          UPDATE rooms
            SET status = 1, version = version + 1, updated_at = SYSUTCDATETIME()
          WHERE id = @rId;
        `);
    }
    await transaction.commit();
    return { groupId, message: 'Check-in thành công' };
  } catch (err) {
    await transaction.rollback();
    throw err;
  }
};

const checkOut = async (groupId) => {
  const records = await bookingRepo.findGroupById(groupId);
  if (!records || records.length === 0) throw new AppError('Không tìm thấy đơn đặt phòng', 404);
  if (records[0].status !== 2) throw new AppError('Chỉ có thể check-out khi đơn đang ở trạng thái "Đang ở"', 400);

  const pool = await getPool();
  const currentTotal = await pool.request()
    .input('id', sql.Int, groupId)
    .query('SELECT total_amount FROM booking_groups WHERE id = @id');
  const newTotal = currentTotal.recordset[0]?.total_amount || 0;

  const transaction = new sql.Transaction(pool);
  try {
    await transaction.begin();
    const checkoutIso = new Date().toISOString();

    for (const item of records) {
      await new sql.Request(transaction)
        .input('bdId',        sql.Int,       item.detail_id)
        .input('rId',         sql.Int,       item.room_id)
        .input('checkoutNow', sql.DateTime2, checkoutIso)
        .query(`
          UPDATE booking_details
            SET status = 3, actual_checkout = @checkoutNow, updated_at = SYSUTCDATETIME()
          WHERE id = @bdId;
          UPDATE rooms
            SET status = 4, version = version + 1, updated_at = SYSUTCDATETIME()
          WHERE id = @rId;
        `);
    }

    await new sql.Request(transaction)
      .input('id', sql.Int, groupId)
      .query('UPDATE booking_groups SET status = 3, updated_at = SYSUTCDATETIME() WHERE id = @id');

    await transaction.commit();
    return { groupId, message: 'Check-out thành công', newTotal };
  } catch (err) {
    await transaction.rollback();
    throw err;
  }
};

const processPayment = async (groupId, method) => {
  const records = await bookingRepo.findGroupById(groupId);
  if (!records || records.length === 0) throw new AppError('Không tìm thấy đơn đặt phòng', 404);
  if (records[0].status !== 3) throw new AppError('Chỉ thanh toán được sau khi đã check-out', 400);

  const totalAmount = records[0].total_amount || 0;
  const branchId    = records[0].branch_id;

  const pool = await getPool();
  const transaction = new sql.Transaction(pool);
  try {
    await transaction.begin();

    await new sql.Request(transaction)
      .input('id', sql.Int, groupId)
      .query('UPDATE booking_groups SET status = 4, updated_at = SYSUTCDATETIME() WHERE id = @id');

    const invoiceNo = `INV-${Date.now()}`;
    const invResult = await new sql.Request(transaction)
      .input('branch_id',  sql.Int,           branchId)
      .input('groupId',    sql.Int,           groupId)
      .input('invNo',      sql.VarChar(50),   invoiceNo)
      .input('grandTotal', sql.Decimal(15,2), totalAmount)
      .query(`
        INSERT INTO invoices (branch_id, booking_group_id, invoice_no, grand_total, tax_amount, paid_amount, status)
        OUTPUT INSERTED.id
        VALUES (@branch_id, @groupId, @invNo, @grandTotal, 0, 0, 0)
      `);

    const invoiceId = invResult.recordset[0].id;
    const methodMap = { CASH: 0, QR_CODE: 1, BANK_TRANSFER: 2, CARD: 1 };
    const payMethod = methodMap[method?.toUpperCase()] ?? 0;

    await new sql.Request(transaction)
      .input('invoiceId', sql.Int,           invoiceId)
      .input('method',    sql.TinyInt,       payMethod)
      .input('amount',    sql.Decimal(15,2), totalAmount)
      .query('INSERT INTO payments (invoice_id, payment_method, amount, payment_time) VALUES (@invoiceId, @method, @amount, SYSUTCDATETIME())');

    await new sql.Request(transaction)
      .input('invoiceId', sql.Int,           invoiceId)
      .input('amount',    sql.Decimal(15,2), totalAmount)
      .query('UPDATE invoices SET paid_amount = @amount, status = 1, updated_at = SYSUTCDATETIME() WHERE id = @invoiceId');

    await transaction.commit();
    return { invoiceNo, invoiceId, amount: totalAmount, status: 'Paid' };
  } catch (err) {
    await transaction.rollback();
    throw err;
  }
};

const getBookingDetails = async (groupId) => {
  const records = await bookingRepo.findGroupById(groupId);
  if (!records || !records.length) throw new AppError('Không tìm thấy đơn', 404);
  return records;
};

module.exports = {
  getAllBookings, createBooking, checkIn, checkOut, processPayment, getBookingDetails,
  // Export để dùng trong tests hoặc nơi khác
  calcHourlyAmount, calcNightlyAmount
};