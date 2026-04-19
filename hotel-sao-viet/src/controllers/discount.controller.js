const discountRepo = require('../repositories/discount.repo');
const { sendSuccess } = require('../utils/response');
const AppError = require('../utils/appError');

const getAllRules = async (req, res, next) => {
  try {
    const data = await discountRepo.findAll();
    sendSuccess(res, data, 'Lấy danh sách luật giảm giá thành công');
  } catch (err) { next(err); }
};

const getActiveRules = async (req, res, next) => {
  try {
    const branchId = req.query.branchId ? parseInt(req.query.branchId) : null;
    const data = await discountRepo.findActiveRules(branchId);
    sendSuccess(res, data, 'Lấy luật giảm giá thành công');
  } catch (err) { next(err); }
};

const createRule = async (req, res, next) => {
  try {
    const data = await discountRepo.create(req.body);
    sendSuccess(res, data, 'Tạo luật giảm giá thành công', 201);
  } catch (err) { next(err); }
};

const updateRule = async (req, res, next) => {
  try {
    const existing = await discountRepo.findById(req.params.id);
    if (!existing) throw new AppError('Không tìm thấy luật giảm giá', 404);
    const data = await discountRepo.update(req.params.id, req.body);
    sendSuccess(res, data, 'Cập nhật thành công');
  } catch (err) { next(err); }
};

const deleteRule = async (req, res, next) => {
  try {
    const existing = await discountRepo.findById(req.params.id);
    if (!existing) throw new AppError('Không tìm thấy luật giảm giá', 404);
    await discountRepo.delete(req.params.id);
    sendSuccess(res, null, 'Xóa luật giảm giá thành công');
  } catch (err) { next(err); }
};

module.exports = { getAllRules, getActiveRules, createRule, updateRule, deleteRule };