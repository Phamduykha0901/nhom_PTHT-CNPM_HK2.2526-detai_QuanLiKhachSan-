// routes/discount.routes.js
const express = require('express');
const router = express.Router();
const discountController = require('../controllers/discount.controller');
const { authenticate, authorize } = require('../middleware/auth');

router.use(authenticate);

// Xem tất cả rules: Admin, Manager, Lễ tân
router.get('/',        authorize(0, 1, 2), discountController.getAllRules);

// Xem rules đang active — dùng cho frontend preview giảm giá khi đặt phòng
router.get('/active',  discountController.getActiveRules);

// CRUD: Admin và Manager đều thao tác được
router.post('/',       authorize(0, 1), discountController.createRule);
router.put('/:id',     authorize(0, 1), discountController.updateRule);
router.delete('/:id',  authorize(0, 1), discountController.deleteRule);

module.exports = router;