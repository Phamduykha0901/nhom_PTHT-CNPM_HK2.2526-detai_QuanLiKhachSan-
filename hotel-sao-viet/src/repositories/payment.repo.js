const { getPool, sql } = require('../config/db');

class PaymentRepository {
  async create(data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('invoice_id', sql.Int, data.invoice_id)
      .input('payment_method', sql.TinyInt, data.payment_method)
      .input('amount', sql.Decimal(15, 2), data.amount)
      .input('transaction_id', sql.VarChar, data.transaction_id || null)
      .query(`
        INSERT INTO payments (invoice_id, payment_method, amount, transaction_id, payment_time)
        OUTPUT INSERTED.*
        VALUES (@invoice_id, @payment_method, @amount, @transaction_id, SYSUTCDATETIME())
      `);
    return result.recordset[0];
  }

  async findInvoiceById(invoiceId) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, invoiceId)
      .query('SELECT * FROM invoices WHERE id = @id AND is_deleted = 0');
    return result.recordset[0];
  }
}

module.exports = new PaymentRepository();