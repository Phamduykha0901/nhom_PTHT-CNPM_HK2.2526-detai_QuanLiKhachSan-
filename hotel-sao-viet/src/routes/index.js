// routes/index.js
const express = require('express');
const router = express.Router();

const authRoutes     = require('./auth.routes');
const roomRoutes     = require('./room.routes');
const customerRoutes = require('./customer.routes');
const bookingRoutes  = require('./booking.routes');
const invoiceRoutes  = require('./invoice.routes');
const paymentRoutes  = require('./payment.routes');
const serviceRoutes  = require('./service.routes');
const employeeRoutes = require('./employee.routes');
const reportRoutes   = require('./report.routes');
const branchRoutes   = require('./branch.routes');
const discountRoutes = require('./discount.routes');   // ← THÊM MỚI

router.use('/auth',      authRoutes);
router.use('/rooms',     roomRoutes);
router.use('/customers', customerRoutes);
router.use('/bookings',  bookingRoutes);
router.use('/invoices',  invoiceRoutes);
router.use('/payments',  paymentRoutes);
router.use('/services',  serviceRoutes);
router.use('/employees', employeeRoutes);
router.use('/reports',   reportRoutes);
router.use('/branches',  branchRoutes);
router.use('/discounts', discountRoutes);              // ← THÊM MỚI

module.exports = router;