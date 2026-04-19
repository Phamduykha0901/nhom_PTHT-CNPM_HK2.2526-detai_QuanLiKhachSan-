const express = require('express');
const router = express.Router();
const authController = require('../controllers/auth.controller');
const { authenticate } = require('../middleware/auth'); // Lấy hàm ra từ object
const { validate } = require('../middleware/validate'); 
const { loginLimiter } = require('../middleware/rateLimit');
const Joi = require('joi');

// Schema validate cho Login
const loginSchema = Joi.object({
  username: Joi.string().required(),
  password: Joi.string().min(6).required()
});

// Các endpoint POST
router.post('/login', loginLimiter, validate(loginSchema), authController.login);
router.post('/refresh', authController.refresh);
router.post('/logout', authController.logout);

// Endpoint GET 
router.get('/me', authenticate, authController.getMe);

module.exports = router;