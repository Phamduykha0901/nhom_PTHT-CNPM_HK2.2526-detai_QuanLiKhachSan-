const { getPool, sql } = require('../config/db');

class InvoiceRepository {
  async findAll() {
    const pool = await getPool();
    const result = await pool.request()
      .query(`
        SELECT i.*, bg.booking_no, c.full_name as customer_name
        FROM invoices i
        JOIN booking_groups bg ON i.booking_group_id = bg.id
        JOIN customers c ON bg.primary_customer_id = c.id
        WHERE i.is_deleted = 0
        ORDER BY i.created_at DESC
      `);
    return result.recordset;
  }

  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query(`
        SELECT i.*, bg.booking_no, c.full_name as customer_name
        FROM invoices i
        JOIN booking_groups bg ON i.booking_group_id = bg.id
        JOIN customers c ON bg.primary_customer_id = c.id
        WHERE i.id = @id AND i.is_deleted = 0
      `);
    return result.recordset[0];
  }

  async findByBookingGroupId(bgId) {
    const pool = await getPool();
    const result = await pool.request()
      .input('bgId', sql.Int, bgId)
      .query('SELECT * FROM invoices WHERE booking_group_id = @bgId AND is_deleted = 0');
    return result.recordset[0];
  }

  async createInvoice(invoiceData, items, transaction) {
    const request = new sql.Request(transaction);
    const result = await request
      .input('branch_id', sql.Int, invoiceData.branch_id)
      .input('bg_id', sql.Int, invoiceData.booking_group_id)
      .input('inv_no', sql.VarChar, invoiceData.invoice_no)
      .input('grand_total', sql.Decimal(15, 2), invoiceData.total_amount || 0)
      .input('tax', sql.Decimal(15, 2), invoiceData.tax_amount || 0)
      .query(`
        INSERT INTO invoices (branch_id, booking_group_id, invoice_no, grand_total, tax_amount, paid_amount, status)
        OUTPUT INSERTED.id
        VALUES (@branch_id, @bg_id, @inv_no, @grand_total, @tax, 0, 0)
      `);

    const invoiceId = result.recordset[0].id;

    for (const item of items) {
      await new sql.Request(transaction)
        .input('inv_id', sql.Int, invoiceId)
        .input('type', sql.TinyInt, item.item_type)
        .input('desc', sql.NVarChar, item.description)
        .input('qty', sql.Int, item.quantity)
        .input('price', sql.Decimal(15, 2), item.unit_price)
        .query(`
          INSERT INTO invoice_items (invoice_id, item_type, description, quantity, unit_price, is_deleted)
          VALUES (@inv_id, @type, @desc, @qty, @price, 0)
        `);
    }
    return { invoiceId, invoice_no: invoiceData.invoice_no };
  }
}

module.exports = new InvoiceRepository();