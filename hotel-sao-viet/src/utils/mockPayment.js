const axios = require('axios');

const generateQRCode = (amount, description) => {
  // Giả lập tạo link QR (Kha có thể dùng VietQR API thật ở đây)
  return `https://api.vietqr.io/image/970422-123456789-compact.jpg?amount=${amount}&addInfo=${description}`;
};

const verifyPaymentStatus = async (transactionId) => {
  // Giả lập trả về luôn thành công sau 2 giây
  return new Promise((resolve) => {
    setTimeout(() => resolve({ success: true, status: 'PAID' }), 2000);
  });
};

module.exports = { generateQRCode, verifyPaymentStatus };