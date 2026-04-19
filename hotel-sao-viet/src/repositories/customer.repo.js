const { getPool, sql } = require('../config/db');

class CustomerRepository {
  async findAll({ search, offset, limit }) {
    const pool = await getPool();
    const query = `
      SELECT *, COUNT(*) OVER() as total_count
      FROM customers
      WHERE is_deleted = 0
        AND (@search IS NULL OR full_name LIKE '%' + @search + '%'
             OR id_card LIKE '%' + @search + '%'
             OR phone_number LIKE '%' + @search + '%')
      ORDER BY created_at DESC
      OFFSET @offset ROWS FETCH NEXT @limit ROWS ONLY
    `;

    const result = await pool.request()
      .input('search', sql.NVarChar, search)
      .input('offset', sql.Int, offset)
      .input('limit', sql.Int, limit)
      .query(query);
    return result.recordset;
  }

  async findById(id) {
    const pool = await getPool();
    const result = await pool.request()
      .input('id', sql.Int, id)
      .query('SELECT * FROM customers WHERE id = @id AND is_deleted = 0');
    return result.recordset[0];
  }

  async create(data) {
    const pool = await getPool();
    const result = await pool.request()
      .input('full_name', sql.NVarChar, data.full_name)
      .input('gender', sql.TinyInt, data.gender || 0)
      .input('id_card', sql.NVarChar, data.id_card)
      .input('nationality', sql.NVarChar, data.nationality || 'Việt Nam')
      .input('phone_number', sql.VarChar, data.phone_number)
      .input('email', sql.NVarChar, data.email || null)
      .input('date_of_birth', sql.Date, data.date_of_birth || null)
      .input('address', sql.NVarChar, data.address || null)
      .input('customer_type', sql.TinyInt, data.customer_type || 0)
      .query(`
        INSERT INTO customers (full_name, gender, id_card, nationality, phone_number, email, date_of_birth, address, customer_type, is_deleted)
        OUTPUT INSERTED.*
        VALUES (@full_name, @gender, @id_card, @nationality, @phone_number, @email, @date_of_birth, @address, @customer_type, 0)
      `);
    return result.recordset[0];
  }
  async update(id, data) {
  const pool = await getPool();
  const result = await pool.request()
    .input('id', sql.Int, id)
    .input('full_name', sql.NVarChar, data.full_name)
    .input('gender', sql.TinyInt, data.gender)
    .input('id_card', sql.NVarChar, data.id_card)
    .input('nationality', sql.NVarChar, data.nationality || 'Việt Nam')
    .input('phone_number', sql.VarChar, data.phone_number || null)
    .input('email', sql.NVarChar, data.email || null)
    .input('date_of_birth', sql.Date, data.date_of_birth || null)
    .input('address', sql.NVarChar, data.address || null)
    .input('customer_type', sql.TinyInt, data.customer_type || 0)
    .query(`
      UPDATE customers
      SET full_name=@full_name, gender=@gender, id_card=@id_card,
          nationality=@nationality, phone_number=@phone_number,
          email=@email, date_of_birth=@date_of_birth,
          address=@address, customer_type=@customer_type,
          updated_at=SYSUTCDATETIME()
      OUTPUT INSERTED.*
      WHERE id=@id AND is_deleted=0
    `);
  return result.recordset[0];
}
}

module.exports = new CustomerRepository();