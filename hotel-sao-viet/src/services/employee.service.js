const employeeRepo = require('../repositories/employee.repo');
const bcrypt = require('bcryptjs');
const AppError = require('../utils/appError');

class EmployeeService {
  async getAllEmployees(filters) {
    const { page = 1, limit = 10, branchId, isActive, role, search } = filters;
    const offset = (page - 1) * limit;

    const employees = await employeeRepo.findAll({ branchId, isActive, role, search, offset, limit });
    const total = employees.length > 0 ? employees[0].total_count : 0;

    return {
      employees,
      pagination: { page, limit, total, totalPages: Math.ceil(total / limit) }
    };
  }

  async getEmployeeById(id) {
    const emp = await employeeRepo.findById(id);
    if (!emp) throw new AppError('Không tìm thấy nhân viên', 404);
    return emp;
  }

  async createEmployee(data) {
    const exists = await employeeRepo.checkExists(data.employee_no, data.username);
    if (exists.empExists > 0) throw new AppError('Mã nhân viên đã tồn tại', 400);
    if (exists.userExists > 0) throw new AppError('Tên đăng nhập đã tồn tại', 400);

    const password_hash = await bcrypt.hash(data.password, 10);

    const empId = await employeeRepo.createEmployeeTransaction(
      {
        branch_id: data.branch_id,
        employee_no: data.employee_no,
        full_name: data.full_name,
        phone: data.phone,
        email: data.email
      },
      {
        username: data.username,
        password_hash,
        role: data.role
      }
    );

    return { employeeId: empId, message: 'Tạo nhân viên và tài khoản thành công' };
  }

  async updateEmployee(id, data) {
    const emp = await employeeRepo.findById(id);
    if (!emp) throw new AppError('Không tìm thấy nhân viên', 404);

    // Nếu đổi mật khẩu thì hash lại
    let password_hash = null;
    if (data.password && data.password.trim()) {
      if (data.password.length < 6) throw new AppError('Mật khẩu phải có ít nhất 6 ký tự', 400);
      password_hash = await bcrypt.hash(data.password, 10);
    }

    await employeeRepo.updateEmployee(id, {
      full_name: data.full_name,
      phone: data.phone,
      email: data.email,
      branch_id: data.branch_id,
      is_active: data.is_active,
      role: data.role,
      password_hash // null nếu không đổi mật khẩu
    });

    return { message: 'Cập nhật nhân viên thành công' };
  }

  async deleteEmployee(id) {
    const emp = await employeeRepo.findById(id);
    if (!emp) throw new AppError('Không tìm thấy nhân viên', 404);

    // Xóa mềm nhân viên + vô hiệu hóa tài khoản
    await employeeRepo.deleteEmployee(id);
    return { message: 'Đã xóa nhân viên và vô hiệu hóa tài khoản đăng nhập' };
  }
  async updateEmployee(id, data) {
    const exists = await employeeRepo.findById(id);
    if (!exists) throw new AppError('Không tìm thấy nhân viên', 404);
    return await employeeRepo.update(id, data);
  }
  async deleteEmployee(id) {
    const exists = await employeeRepo.findById(id);
    if (!exists) throw new AppError('Không tìm thấy nhân viên', 404);
    return await employeeRepo.softDelete(id);
  }
}


module.exports = new EmployeeService();