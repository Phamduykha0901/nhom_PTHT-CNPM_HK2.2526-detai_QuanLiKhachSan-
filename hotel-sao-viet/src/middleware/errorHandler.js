module.exports = (err, req, res, next) => {
  err.statusCode = err.statusCode || 500;

  console.error(`[${new Date().toISOString()}] LỖI: ${err.message}`);
  if (process.env.NODE_ENV === 'development') {
    console.error(err.stack);
  }

  if (err.isOperational) {
    return res.status(err.statusCode).json({
      success: false,
      message: err.message,
      data: null
    });
  }

  // Lỗi hệ thống chưa xác định
  return res.status(500).json({
    success: false,
    message: 'Lỗi hệ thống nội bộ, vui lòng thử lại sau',
    data: null
  });
};