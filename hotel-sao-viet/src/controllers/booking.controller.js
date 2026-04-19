const bookingService = require('../services/booking.service');
const { sendSuccess } = require('../utils/response');

const getAllBookings = async (req, res, next) => {
  try {
    const data = await bookingService.getAllBookings();
    sendSuccess(res, data, 'Lấy danh sách thành công');
  } catch (err) { next(err); }
};

const createBooking = async (req, res, next) => {
  try {
    const data = await bookingService.createBooking(req.body);
    sendSuccess(res, data, 'Đặt phòng thành công', 201);
  } catch (err) { next(err); }
};

const checkIn = async (req, res, next) => {
  try {
    const data = await bookingService.checkIn(req.params.id);
    sendSuccess(res, data, 'Check-in thành công');
  } catch (err) { next(err); }
};

const checkOut = async (req, res, next) => {
  try {
    const data = await bookingService.checkOut(req.params.id);
    sendSuccess(res, data, 'Check-out thành công');
  } catch (err) { next(err); }
};
const payBooking = async (req, res, next) => {
  try {
    const { id } = req.params;
    const { payment_method } = req.body; // Giả lập: 'QR_CODE', 'CASH', 'BANK_TRANSFER'
    const data = await bookingService.processPayment(id, payment_method);
    sendSuccess(res, data, 'Thanh toán thành công! Hệ thống đã ghi nhận hóa đơn.');
  } catch (err) { next(err); }
};
const getBookingDetails = async (req, res, next) => {
  try {
    const data = await bookingService.getBookingDetails(req.params.id);
    sendSuccess(res, data, 'Lấy chi tiết đặt phòng thành công');
  } catch(err) { next(err); }
};
const getBookingServices = async (req, res, next) => {
  try {
    const serviceRepo = require('../repositories/service.repo');
    const bill = await serviceRepo.getServiceBill(req.params.id);
    sendSuccess(res, bill.service_charges || [], 'Lấy dịch vụ thành công');
  } catch(err) { next(err); }
};

module.exports = { getAllBookings, createBooking, checkIn, checkOut, payBooking, getBookingDetails, getBookingServices };