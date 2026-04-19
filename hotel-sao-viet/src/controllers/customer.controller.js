const customerService = require('../services/customer.service');
const { sendSuccess } = require('../utils/response');

// 1. Lấy danh sách khách hàng (Có phân trang và tìm kiếm)
const getCustomers = async (req, res, next) => {
  try {
    const filters = {
      search: req.query.search || null,
      page: Math.max(1, parseInt(req.query.page) || 1),
      limit: Math.min(100, parseInt(req.query.limit) || 10)
    };
    const { customers, pagination } = await customerService.getAllCustomers(filters);
    sendSuccess(res, customers, 'Lấy danh sách khách hàng thành công', 200, pagination);
  } catch (err) { next(err); }
};

// 2. Thêm khách hàng mới (HÀM NÀY SẼ GIẢI QUYẾT LỖI 400)
const createCustomer = async (req, res, next) => {
  try {
    const data = await customerService.createCustomer(req.body);
    sendSuccess(res, data, 'Thêm khách hàng thành công', 201);
  } catch (err) { next(err); }
};

// 3. Lấy chi tiết một khách hàng theo ID
const getCustomer = async (req, res, next) => {
  try {
    const data = await customerService.getCustomerById(req.params.id);
    sendSuccess(res, data, 'Lấy chi tiết khách hàng thành công');
  } catch (err) { next(err); }
};
const updateCustomer = async (req, res, next) => {
  try {
    const data = await customerService.updateCustomer(req.params.id, req.body);
    sendSuccess(res, data, 'Cập nhật khách hàng thành công');
  } catch (err) { next(err); }
};

//  Xuất tất cả các hàm để file routes gọi được
module.exports = {
  getCustomers,
  createCustomer,
  getCustomer,
  updateCustomer
};