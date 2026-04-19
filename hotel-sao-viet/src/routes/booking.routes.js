const express = require('express');
const router = express.Router();
const bookingController = require('../controllers/booking.controller');
const { authenticate, authorize } = require('../middleware/auth');

router.get('/', authenticate, authorize(0, 1, 2, 3, 4), bookingController.getAllBookings);
router.post('/', authenticate, bookingController.createBooking);
router.patch('/:id/checkin', authenticate, authorize(0, 1, 2), bookingController.checkIn);
router.patch('/:id/checkout', authenticate, authorize(0, 1, 2), bookingController.checkOut);
router.get('/:id/details', authenticate, authorize(0,1,2,4), bookingController.getBookingDetails);
router.get('/:id/services', authenticate, authorize(0,1,2,4), bookingController.getBookingServices);
// Thanh toán giả lập (POST)
router.post('/:id/pay', authenticate, bookingController.payBooking);

module.exports = router;