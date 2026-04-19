const invoiceService = require('../services/invoice.service');
const { sendSuccess } = require('../utils/response');

// 1. Lấy danh sách tất cả hóa đơn (Để Admin thống kê doanh thu)
const getAllInvoices = async (req, res, next) => {
  try {
    const data = await invoiceService.getAllInvoices();
    sendSuccess(res, data, 'Lấy danh sách hóa đơn thành công');
  } catch (err) { next(err); }
};

// 2. Xem chi tiết 1 hóa đơn cụ thể (Để in ra hoặc hiển thị QR)
const getInvoiceDetails = async (req, res, next) => {
  try {
    const { id } = req.params;
    const data = await invoiceService.getInvoiceById(id);
    sendSuccess(res, data, 'Lấy chi tiết hóa đơn thành công');
  } catch (err) { next(err); }
};

module.exports = {
  getAllInvoices,
  getInvoiceDetails
};