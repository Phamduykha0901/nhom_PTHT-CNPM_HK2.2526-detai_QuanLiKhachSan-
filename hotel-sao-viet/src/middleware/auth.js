const jwt = require('jsonwebtoken');
const AppError = require('../utils/appError');

const authenticate = (req, res, next) => {
  const token = req.headers.authorization?.split(' ')[1];
  if (!token) return next(new AppError('Chưa đăng nhập', 401));
  try {
    req.user = jwt.verify(token, process.env.JWT_SECRET);
    next();
  } catch {
    next(new AppError('Token không hợp lệ hoặc đã hết hạn', 401));
  }
};

const authorize = (...roles) => (req, res, next) => {
  if (!roles.includes(req.user.role))
    return next(new AppError('Bạn không có quyền thực hiện thao tác này', 403));
  next();
};

module.exports = { authenticate, authorize };