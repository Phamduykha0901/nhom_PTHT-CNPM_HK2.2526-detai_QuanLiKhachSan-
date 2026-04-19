const serviceRepo = require('../repositories/service.repo');
const AppError = require('../utils/appError');

class ServiceService {
  async getAllServices(filters) {
    return await serviceRepo.findAll(filters);
  }

  // ✅ THÊM MỚI
  async createService(data) {
    if (!data.code || !data.name || !data.price || !data.unit || !data.branch_id)
      throw new AppError('Vui lòng nhập đầy đủ thông tin dịch vụ', 400);
    return await serviceRepo.create(data);
  }

  // ✅ THÊM MỚI
  async updateService(id, data) {
    const svc = await serviceRepo.findById(id);
    if (!svc) throw new AppError('Không tìm thấy dịch vụ', 404);
    return await serviceRepo.update(id, data);
  }

  // ✅ THÊM MỚI
  async deleteService(id) {
    const svc = await serviceRepo.findById(id);
    if (!svc) throw new AppError('Không tìm thấy dịch vụ', 404);
    await serviceRepo.delete(id);
    return { message: 'Đã xóa dịch vụ thành công' };
  }

  async useService(data) {
    const service = await serviceRepo.findById(data.service_id);
    if (!service) throw new AppError('Dịch vụ không tồn tại', 404);

    const detail = await serviceRepo.findBookingDetailById(data.booking_detail_id);
    if (!detail) throw new AppError('Không tìm thấy chi tiết đặt phòng', 404);
    if (detail.status !== 2) throw new AppError('Chỉ thêm được dịch vụ cho phòng đang có khách', 400);

    // ✅ Kiểm tra dịch vụ phải cùng chi nhánh với phòng
    const { getPool, sql } = require('../config/db');
    const pool = await getPool();
    const roomRes = await pool.request()
      .input('id', sql.Int, detail.room_id)
      .query('SELECT branch_id FROM rooms WHERE id = @id');
    const roomBranchId = roomRes.recordset[0]?.branch_id;
    if (service.branch_id !== roomBranchId)
      throw new AppError(`Dịch vụ "${service.name}" thuộc chi nhánh khác, không thể áp dụng cho phòng này`, 400);

    const usage = await serviceRepo.addServiceUsage({ ...data, unit_price: service.price });
    const serviceTotal = service.price * data.quantity;
    await serviceRepo.addToBookingTotal(detail.booking_group_id, serviceTotal);
    const bill = await serviceRepo.getServiceBill(detail.booking_group_id);

    return {
      usage,
      service_name:  service.name,
      unit_price:    service.price,
      quantity:      data.quantity,
      service_total: serviceTotal,
      bill
    };
  }
}

module.exports = new ServiceService();