const express = require('express');
const router = express.Router();
const paymentController = require('../controllers/payment.controller');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const Joi = require('joi');

const paymentSchema = Joi.object({
  invoice_id: Joi.number().integer().required(),
  payment_method: Joi.number().valid(0, 1, 2).required(), // 0:Cash, 1:Card, 2:Transfer
  amount: Joi.number().positive().precision(2).required(),
  transaction_id: Joi.string().max(100).allow(null, '')
});

router.use(authenticate);

// Thanh toán thông thường
router.post('/', validate(paymentSchema), paymentController.createPayment);

// Thanh toán giả lập online
router.post('/mock-online', validate(paymentSchema), paymentController.createMockPayment);

module.exports = router;