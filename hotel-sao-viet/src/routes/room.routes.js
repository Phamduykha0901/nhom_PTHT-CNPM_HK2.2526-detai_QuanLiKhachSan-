const express = require('express');
const router = express.Router();
const roomController = require('../controllers/room.controller');
const { authenticate, authorize } = require('../middleware/auth');

// --- QUẢN LÝ LOẠI PHÒNG (ROOM TYPES) ---
// Thêm loại phòng mới (Chỉ Admin/Manager - role 0, 1)
router.post('/types', authenticate, authorize(0, 1), roomController.createRoomType);

// Xem danh sách loại phòng
router.get('/types', authenticate, roomController.getRoomTypes);


// --- QUẢN LÝ PHÒNG (ROOMS) ---
// Thêm phòng mới (Chỉ Admin/Manager)
router.post('/', authenticate, authorize(0, 1), roomController.createRoom);

// Xem danh sách tất cả phòng
router.get('/', authenticate, roomController.getRooms);

// Tìm phòng trống (Phải để trước /:id để tránh bị hiểu nhầm là ID)
router.get('/available', authenticate, roomController.getAvailableRooms);

// Cập nhật thông tin phòng
router.put('/:id', authenticate, authorize(0, 1), roomController.updateRoom);

// Đổi trạng thái phòng (Admin, Manager, Receptionist, Housekeeping)
router.patch('/:id/status', authenticate, authorize(0, 1, 2, 3), roomController.updateStatus);

module.exports = router;