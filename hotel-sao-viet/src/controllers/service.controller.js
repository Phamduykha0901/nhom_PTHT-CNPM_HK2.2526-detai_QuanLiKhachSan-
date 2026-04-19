const serviceService = require('../services/service.service');
const { sendSuccess } = require('../utils/response');

const getServices = async (req, res, next) => {
  try {
    const data = await serviceService.getAllServices({
      branchId: req.query.branchId ? parseInt(req.query.branchId) : null,
      search:   req.query.search || null
    });
    sendSuccess(res, data, 'Lấy danh sách dịch vụ thành công');
  } catch (err) { next(err); }
};

const createService = async (req, res, next) => {
  try {
    const data = await serviceService.createService(req.body);
    sendSuccess(res, data, 'Tạo dịch vụ thành công');
  } catch (err) { next(err); }
};

const updateService = async (req, res, next) => {
  try {
    const data = await serviceService.updateService(req.params.id, req.body);
    sendSuccess(res, data, 'Cập nhật dịch vụ thành công');
  } catch (err) { next(err); }
};

const deleteService = async (req, res, next) => {
  try {
    const data = await serviceService.deleteService(req.params.id);
    sendSuccess(res, data, data.message);
  } catch (err) { next(err); }
};

const addUsage = async (req, res, next) => {
  try {
    const data = await serviceService.useService(req.body);
    sendSuccess(res, data, 'Thêm dịch vụ vào phòng thành công');
  } catch (err) { next(err); }
};

module.exports = { getServices, createService, updateService, deleteService, addUsage };