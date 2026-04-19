const express = require('express');
const router = express.Router();
const customerController = require('../controllers/customer.controller');
const { authenticate } = require('../middleware/auth');
const { validate } = require('../middleware/validate');
const Joi = require('joi');

const customerSchema = Joi.object({
  full_name: Joi.string().min(2).max(150).required(),
  gender: Joi.number().valid(0, 1, 2).required(),
  id_card: Joi.string().max(30).required(),              
  nationality: Joi.string().max(100).default('Việt Nam'),
  phone_number: Joi.string().pattern(/^(03|05|07|08|09)[0-9]{8}$/).allow(null, ''), 
  email: Joi.string().email().max(100).allow(null, ''),
  date_of_birth: Joi.date().iso().max('now').allow(null),
  address: Joi.string().max(300).allow(null, ''),
  customer_type: Joi.number().valid(0, 1, 2).default(0)
});

router.use(authenticate);

router.get('/', customerController.getCustomers);
router.get('/:id', customerController.getCustomer);
router.post('/', validate(customerSchema), customerController.createCustomer);
router.put('/:id', validate(customerSchema), customerController.updateCustomer);

module.exports = router;