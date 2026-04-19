const customerRepo = require('../repositories/customer.repo');
const AppError = require('../utils/appError');

class CustomerService {
  async getAllCustomers(filters) {
    const { page, limit, search } = filters;
    const offset = (page - 1) * limit;
    const customers = await customerRepo.findAll({ search, offset, limit });
    const total = customers.length > 0 ? customers[0].total_count : 0;
    return {
      customers,
      pagination: { page, limit, total, totalPages: Math.ceil(total / limit) }
    };
  }

  async createCustomer(data) {
    if (!data.full_name || !data.id_card) {
      throw new AppError('Vui lòng nhập đầy đủ Họ tên và Số giấy tờ tùy thân', 400);
    }
    return await customerRepo.create(data);
  }

  async getCustomerById(id) {
    const customer = await customerRepo.findById(id);
    if (!customer) throw new AppError('Không tìm thấy khách hàng', 404);
    return customer;
  }
  async updateCustomer(id, data) {
    const existing = await customerRepo.findById(id);
    if (!existing) throw new AppError('Không tìm thấy khách hàng', 404);
    return await customerRepo.update(id, data);
  }
}

module.exports = new CustomerService();