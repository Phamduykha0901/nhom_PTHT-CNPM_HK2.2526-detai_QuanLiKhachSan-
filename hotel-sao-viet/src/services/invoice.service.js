const invoiceRepo = require('../repositories/invoice.repo');
const { getPool, sql } = require('../config/db');
const AppError = require('../utils/appError');

class InvoiceService {
  async getAllInvoices() {
    return await invoiceRepo.findAll();
  }

  async getInvoiceById(id) {
    const invoice = await invoiceRepo.findById(id);
    if (!invoice) throw new AppError('Không tìm thấy hóa đơn này', 404);
    return invoice;
  }

  // ✅ FIX: Dùng đúng tên cột DB: checkin_date / checkout_date
  //         (cũ dùng expected_checkin / expected_checkout không tồn tại trong schema)
  async generateInvoice(bookingGroupId, transaction) {
    const existing = await invoiceRepo.findByBookingGroupId(bookingGroupId);
    if (existing) return existing;

    const request = new sql.Request(transaction);
    const bookingData = await request
      .input('bgId', sql.Int, bookingGroupId)
      .query(`
        SELECT bg.branch_id, bg.total_amount,
               bd.id as bd_id, bd.room_rate,
               bd.checkin_date, bd.checkout_date,
               r.room_number
        FROM booking_groups bg
        JOIN booking_details bd ON bg.id = bd.booking_group_id
        JOIN rooms r ON bd.room_id = r.id
        WHERE bg.id = @bgId AND bg.is_deleted = 0
      `);

    const records = bookingData.recordset;
    if (records.length === 0) throw new AppError('Không tìm thấy dữ liệu đặt phòng để xuất hóa đơn', 404);

    const invoiceItems = [];

    for (const row of records) {
      const nights = Math.max(1, Math.ceil(
        (new Date(row.checkout_date) - new Date(row.checkin_date)) / (1000 * 60 * 60 * 24)
      ));
      invoiceItems.push({
        item_type: 0,
        description: `Tiền phòng ${row.room_number} (${nights} đêm)`,
        quantity: nights,
        unit_price: row.room_rate
      });

      try {
        const services = await new sql.Request(transaction)
          .input('bdId', sql.Int, row.bd_id)
          .query(`
            SELECT s.name, su.quantity, su.unit_price
            FROM service_usages su
            JOIN services s ON su.service_id = s.id
            WHERE su.booking_detail_id = @bdId AND su.is_deleted = 0
          `);
        services.recordset.forEach(s => {
          invoiceItems.push({
            item_type: 1,
            description: s.name,
            quantity: s.quantity,
            unit_price: s.unit_price
          });
        });
      } catch (e) {
        console.log('Chưa có dữ liệu dịch vụ cho phòng này');
      }
    }

    const invoice_no = `INV-${Date.now()}`;
    return await invoiceRepo.createInvoice({
      branch_id: records[0].branch_id,
      booking_group_id: bookingGroupId,
      invoice_no,
      tax_amount: 0,
      total_amount: records[0].total_amount
    }, invoiceItems, transaction);
  }
}

module.exports = new InvoiceService();