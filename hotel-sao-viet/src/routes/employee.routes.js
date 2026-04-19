const express = require('express');
const router = express.Router();
const employeeController = require('../controllers/employee.controller');
const { authenticate, authorize } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const Joi = require('joi');

const employeeSchema = Joi.object({
  branch_id: Joi.number().integer().required(),
  employee_no: Joi.string().max(20).required(),
  full_name: Joi.string().min(2).max(150).required(),
  phone: Joi.string().pattern(/^(03|05|07|08|09)[0-9]{8}$/).allow(null, ''),
  email: Joi.string().email().max(100).allow(null, ''),
  username: Joi.string().min(3).max(100).required(),
  password: Joi.string().min(6).max(50).required(),
  role: Joi.number().valid(0, 1, 2, 3, 4).required() // Admin, Manager, Receptionist, Housekeeping, Accountant [cite: 4]
});
//  Schema riêng cho UPDATE - không cần employee_no, username, password
const updateEmployeeSchema = Joi.object({
  full_name:  Joi.string().min(2).max(150).required(),
  phone:      Joi.string().pattern(/^(03|05|07|08|09)[0-9]{8}$/).allow(null, ''),
  email:      Joi.string().email().max(100).allow(null, ''),
  branch_id:  Joi.number().integer().required(),
  role:       Joi.number().valid(0, 1, 2, 3, 4).required(),
  is_active:  Joi.boolean().optional()
});


router.use(authenticate);

// ── MIDDLEWARE BẢO VỆ ────────────────────────────────────────────────────────

// Chặn Quản lý (role=1) tạo/sửa nhân viên có role=0 (Admin) hoặc role=1 (Quản lý)
const blockManagerFromAdminOrManager = (req, res, next) => {
  if (req.user.role === 0) return next(); // Admin thì bỏ qua
  const targetRole = parseInt(req.body.role);
  if (targetRole === 0) {
    return res.status(403).json({ success: false, message: 'Không được tạo/sửa tài khoản có chức vụ Admin' });
  }
  if (targetRole === 1) {
    return res.status(403).json({ success: false, message: 'Chỉ Admin mới được tạo/sửa tài khoản Quản lý' });
  }
  next();
};

// Chặn Quản lý (role=1) sửa tài khoản admin (employee_id=1 / user id=1)
const blockEditAdmin = async (req, res, next) => {
  if (req.user.role === 0) return next(); // Admin thì bỏ qua
  const { getPool, sql } = require('../config/db');
  try {
    const pool = await getPool();
    const result = await pool.request()
      .input('empId', sql.Int, req.params.id)
      .query('SELECT u.role FROM users u WHERE u.employee_id = @empId AND u.is_deleted = 0');
    const targetRole = result.recordset[0]?.role;
    if (targetRole === 0) {
      return res.status(403).json({ success: false, message: 'Không được chỉnh sửa tài khoản Admin' });
    }
    if (targetRole === 1) {
      return res.status(403).json({ success: false, message: 'Chỉ Admin mới được chỉnh sửa tài khoản Quản lý' });
    }
  } catch (err) { return next(err); }
  next();
};

// ── ROUTES ───────────────────────────────────────────────────────────────────
router.get('/',    authorize(0, 1), employeeController.getEmployees);
router.post('/',   authorize(0, 1), validate(employeeSchema), blockManagerFromAdminOrManager, employeeController.createEmployee);
router.put('/:id', authorize(0, 1), blockEditAdmin, validate(updateEmployeeSchema), blockManagerFromAdminOrManager, employeeController.updateEmployee);
router.delete('/:id', authorize(0), employeeController.deleteEmployee);

module.exports = router;