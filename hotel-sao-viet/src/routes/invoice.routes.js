const express = require('express');
const router = express.Router();
const invoiceController = require('../controllers/invoice.controller');
const { authenticate, authorize } = require('../middleware/auth');

router.get('/', authenticate, authorize(0, 1, 2, 4), invoiceController.getAllInvoices);
router.get('/:id', authenticate, invoiceController.getInvoiceDetails);

module.exports = router;