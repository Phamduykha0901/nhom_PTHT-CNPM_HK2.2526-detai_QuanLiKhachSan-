const paymentRepo = require('../repositories/payment.repo');
const AppError = require('../utils/appError');
const { mockOnlinePayment } = require('../utils/mockPayment');

class PaymentService {
  async processPayment(data) {
    // 1. Kiểm tra hóa đơn tồn tại
    const invoice = await paymentRepo.findInvoiceById(data.invoice_id);
    if (!invoice) throw new AppError('Không tìm thấy hóa đơn', 404);
    
    // 2. Kiểm tra nếu đã thanh toán xong (Trạng thái 1 là Paid)
    if (invoice.status === 1) throw new AppError('Hóa đơn này đã được thanh toán đầy đủ', 400);

    // 3. Ghi nhận thanh toán
    const payment = await paymentRepo.create(data);

    // 4. Lấy lại thông tin hóa đơn mới nhất (đã được Trigger cập nhật status/paid_amount)
    const updatedInvoice = await paymentRepo.findInvoiceById(data.invoice_id);

    return { payment, invoice: updatedInvoice };
  }

  async processMockOnline(data) {
    const invoice = await paymentRepo.findInvoiceById(data.invoice_id);
    if (!invoice) throw new AppError('Không tìm thấy hóa đơn', 404);

    // Giả lập gọi Gateway ngân hàng
    const mockResult = await mockOnlinePayment({
      invoiceId: data.invoice_id,
      amount: data.amount,
      method: data.payment_method
    });

    // Nếu mock thành công, lưu vào DB
    const payment = await paymentRepo.create({
      ...data,
      transaction_id: mockResult.transaction_id
    });

    const updatedInvoice = await paymentRepo.findInvoiceById(data.invoice_id);
    return { payment, invoice: updatedInvoice };
  }
}

module.exports = new PaymentService();