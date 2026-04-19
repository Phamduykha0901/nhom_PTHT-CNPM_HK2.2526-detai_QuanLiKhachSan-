const express = require('express');
const router = express.Router();
const serviceController = require('../controllers/service.controller');
const { authenticate, authorize } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const Joi = require('joi');

const usageSchema = Joi.object({
  booking_detail_id: Joi.number().integer().required(),
  service_id:        Joi.number().integer().required(),
  quantity:          Joi.number().integer().min(1).required()
});

const serviceSchema = Joi.object({
  branch_id: Joi.number().integer().required(),
  code:      Joi.string().max(30).required(),
  name:      Joi.string().max(150).required(),
  price:     Joi.number().min(0).required(),
  unit:      Joi.string().max(50).required(),
  stock:     Joi.number().integer().min(0).allow(null).optional()
});

router.use(authenticate);

// Lấy danh sách dịch vụ (tất cả role)
router.get('/', serviceController.getServices);

// Tạo / sửa / xóa dịch vụ (chỉ Admin và Quản lý)
router.post('/',    authorize(0, 1), validate(serviceSchema), serviceController.createService);
router.put('/:id',  authorize(0, 1), validate(serviceSchema), serviceController.updateService);
router.delete('/:id', authorize(0, 1), serviceController.deleteService);

// Thêm dịch vụ cho phòng (Admin, Quản lý, Lễ tân)
router.post('/use', authorize(0, 1, 2), validate(usageSchema), serviceController.addUsage);

module.exports = router;