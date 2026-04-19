const employeeService = require('../services/employee.service');
const { sendSuccess } = require('../utils/response');

const getEmployees = async (req, res, next) => {
  try {
    const filters = {
      branchId: req.query.branchId ? parseInt(req.query.branchId) : null,
      isActive: req.query.isActive !== undefined ? req.query.isActive === 'true' : null,
      role:     req.query.role !== undefined && req.query.role !== '' ? parseInt(req.query.role) : null,
      page: Math.max(1, parseInt(req.query.page) || 1),
      limit: Math.min(100, parseInt(req.query.limit) || 10)
    };
    const data = await employeeService.getAllEmployees(filters);
    sendSuccess(res, data.employees, 'Lấy danh sách nhân viên thành công', 200, data.pagination);
  } catch (err) { next(err); }
};

const createEmployee = async (req, res, next) => {
  try {
    const data = await employeeService.createEmployee(req.body);
    sendSuccess(res, data, 'Tạo nhân viên thành công', 201);
  } catch (err) { next(err); }
};
const updateEmployee = async (req, res, next) => {
  try {
    const data = await employeeService.updateEmployee(req.params.id, req.body);
    sendSuccess(res, data, 'Cập nhật nhân viên thành công');
  } catch(err) { next(err); }
};
const deleteEmployee = async (req, res, next) => {
  try {
    const data = await employeeService.deleteEmployee(req.params.id);
    sendSuccess(res, data, 'Xóa nhân viên thành công');
  } catch(err) { next(err); }
};

module.exports = { getEmployees, createEmployee, updateEmployee, deleteEmployee};