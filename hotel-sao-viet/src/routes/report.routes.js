const express = require('express');
const router = express.Router();
const reportController = require('../controllers/report.controller');
const { authenticate, authorize } = require('../middleware/auth');

// Chỉ Admin, Manager hoặc Kế toán mới được xem báo cáo [cite: 20]
router.use(authenticate, authorize(0, 1, 4));

router.get('/revenue', reportController.getRevenue);   // Báo cáo doanh thu 
router.get('/occupancy', reportController.getOccupancy); // Tỷ lệ lấp đầy phòng 
router.get('/service-revenue', reportController.getServiceRevenue);

module.exports = router; // Đảm bảo không để trống