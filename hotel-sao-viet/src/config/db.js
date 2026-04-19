const sql = require('mssql');
require('dotenv').config();

const config = {
  server: process.env.DB_SERVER,
  
  database: process.env.DB_DATABASE, 
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  port: parseInt(process.env.DB_PORT) || 1433,
  options: {
    encrypt: false, // Vì chạy local nên để false là đúng
    trustServerCertificate: true // Rất quan trọng cho bản Express
  },
  pool: { 
    max: 10, 
    min: 0, 
    idleTimeoutMillis: 30000 
  }
};

let pool;

async function getPool() {
  if (!pool) {
    try {
      // Sử dụng config vừa định nghĩa ở trên
      pool = await sql.connect(config);
      console.log('✅ Đã kết nối thành công tới SQL Server (HotelSaoViet)');
    } catch (err) {
      console.error('❌ Lỗi kết nối Database:', err.message);
      // Xóa pool để lần gọi sau có thể thử kết nối lại
      pool = null; 
      throw err;
    }
  }
  return pool;
}

module.exports = { getPool, sql };