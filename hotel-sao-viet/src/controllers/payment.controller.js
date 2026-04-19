const paymentService = require('../services/payment.service');
const { sendSuccess } = require('../utils/response');

const createPayment = async (req, res, next) => {
  try {
    const data = await paymentService.processPayment(req.body);
    sendSuccess(res, data, 'Thanh toán thành công');
  } catch (err) { next(err); }
};

const createMockPayment = async (req, res, next) => {
  try {
    const data = await paymentService.processMockOnline(req.body);
    sendSuccess(res, data, 'Thanh toán online giả lập thành công');
  } catch (err) { next(err); }
};

module.exports = { createPayment, createMockPayment };