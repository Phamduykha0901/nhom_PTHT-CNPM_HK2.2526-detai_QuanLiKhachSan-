const reportRepo = require('../repositories/report.repo');

// Helper: set end of day 23:59:59.999 để không bị mất dữ liệu cuối ngày
function toEndOfDay(dateStr) {
  const d = new Date(dateStr);
  d.setHours(23, 59, 59, 999);
  return d;
}

class ReportService {
  async getRevenueReport(startDate, endDate, branchId = null) {
    return await reportRepo.getRevenue(
      branchId ? parseInt(branchId) : null,
      new Date(startDate),
      toEndOfDay(endDate)
    );
  }

  async getRoomUsageDensity(branchId = null) {
    return await reportRepo.getOccupancy(
      branchId ? parseInt(branchId) : null
    );
  }

  async getServiceRevenueReport(startDate, endDate, branchId = null) {
    return await reportRepo.getServiceRevenue(
      branchId ? parseInt(branchId) : null,
      new Date(startDate),
      toEndOfDay(endDate)
    );
  }
}

module.exports = new ReportService();