require('dotenv').config(); // LUÔN LUÔN nằm ở dòng số 1 để nạp DB_PASSWORD, JWT_SECRET...
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');
const routes = require('./src/routes/index'); 
const errorHandler = require('./src/middleware/errorHandler');
const { getPool } = require('./src/config/db');

const app = express();

// Middleware
app.use(helmet());
app.use(cors());
app.use(morgan('dev'));
app.use(express.json()); // Để đọc được Body JSON từ Thunder Client

// Kiểm tra nhanh xem biến môi trường đã nạp chưa (Chỉ hiện ở Terminal của Kha)
if (!process.env.JWT_SECRET) {
    console.log('⚠️ Cảnh báo: JWT_SECRET chưa được nạp. Hãy kiểm tra file .env!');
}

// Routes
app.use('/api', routes); 
app.use(errorHandler);

const PORT = process.env.PORT || 3000;

// Kết nối DB trước rồi mới chạy Server
getPool().then(() => {
  app.listen(PORT, () => {
    console.log(`✅ Đã kết nối thành công tới SQL Server (HotelSaoViet)`);
    console.log(`🚀 Server đang chạy tại: http://localhost:${PORT}`);
  });
}).catch(err => {
  console.error('❌ Không thể kết nối DB:', err.message);
  process.exit(1);
});