const express = require('express');
const router = express.Router();
const { authenticate } = require('../middleware/auth');
const { getPool } = require('../config/db');
const { sendSuccess } = require('../utils/response');

router.get('/', authenticate, async (req, res, next) => {
  try {
    const pool = await getPool();
    const result = await pool.request()
      .query('SELECT id, code, name, address, phone, star_rating FROM branches WHERE is_active = 1 AND is_deleted = 0 ORDER BY id');
    sendSuccess(res, result.recordset, 'Lấy danh sách chi nhánh thành công');
  } catch(err) { next(err); }
});

module.exports = router;