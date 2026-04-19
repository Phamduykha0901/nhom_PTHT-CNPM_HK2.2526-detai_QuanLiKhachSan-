const rateLimit = require('express-rate-limit');

const loginLimiter = rateLimit({
  windowMs: 60 * 1000, 
  max: 5,
  message: { success: false, message: 'Quá nhiều lần thử, vui lòng thử lại sau 1 phút' }
});

module.exports = { loginLimiter }; 