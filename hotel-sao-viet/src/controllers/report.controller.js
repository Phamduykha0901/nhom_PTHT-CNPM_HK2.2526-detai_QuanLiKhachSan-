const reportService = require('../services/report.service');
const { sendSuccess } = require('../utils/response');

const getRevenue = async (req, res, next) => {
  try {
    const { startDate, endDate, branchId } = req.query;
    const data = await reportService.getRevenueReport(
      startDate || '2026-01-01',
      endDate   || '2026-12-31',
      branchId  || null
    );
    sendSuccess(res, data, 'Lấy báo cáo doanh thu thành công');
  } catch (err) { next(err); }
};

const getOccupancy = async (req, res, next) => {
  try {
    const { branchId } = req.query;
    const data = await reportService.getRoomUsageDensity(branchId || null);
    sendSuccess(res, data, 'Lấy báo cáo tỷ lệ lấp đầy phòng thành công');
  } catch (err) { next(err); }
};

const getServiceRevenue = async (req, res, next) => {
  try {
    const { startDate, endDate, branchId } = req.query;
    const data = await reportService.getServiceRevenueReport(
      startDate || '2026-01-01',
      endDate   || '2026-12-31',
      branchId  || null
    );
    sendSuccess(res, data, 'Lấy doanh thu dịch vụ thành công');
  } catch (err) { next(err); }
};

module.exports = { getRevenue, getOccupancy, getServiceRevenue };