const roomRepo = require('../repositories/room.repo');
const AppError = require('../utils/appError');

class RoomService {
  async createRoomType(data) {
    return await roomRepo.createType(data);
  }

  async getRoomTypes() {
    return await roomRepo.findAllTypes();
  }

  async createRoom(data) {
    return await roomRepo.create(data);
  }

  async getAllRooms(filters) {
    const { page, limit, branchId, status, floor, typeId, bedType, priceMin, priceMax } = filters;
    const offset = ((page || 1) - 1) * (limit || 20);

    const rooms = await roomRepo.findAll({
      branchId : branchId  ? parseInt(branchId)  : null,
      status   : status    !== undefined && status !== '' ? parseInt(status) : null,
      floor    : floor     ? parseInt(floor)     : null,
      typeId   : typeId    ? parseInt(typeId)    : null,
      bedType  : bedType   || null,
      priceMin : priceMin  ? parseFloat(priceMin) : null,
      priceMax : priceMax  ? parseFloat(priceMax) : null,
      offset,
      limit    : limit || 20,
    });

    const total = rooms.length > 0 ? rooms[0].total_count : 0;
    return {
      rooms,
      pagination: {
        page        : page || 1,
        limit       : limit || 20,
        total,
        totalPages  : Math.ceil(total / (limit || 20)),
      },
    };
  }

  async getAvailableRooms(params) {
    return await roomRepo.findAvailable(params);
  }

  async updateRoom(id, data) {
    const room = await roomRepo.findById(id);
    if (!room) throw new AppError('Không tìm thấy phòng', 404);
    return await roomRepo.update(id, data);
  }

  async updateRoomStatus(id, newStatus, currentVersion) {
    const affected = await roomRepo.updateStatus(id, newStatus, currentVersion);
    if (affected === 0) {
      throw new AppError('Dữ liệu phòng đã thay đổi, vui lòng tải lại trang', 409);
    }
    return { message: 'Cập nhật trạng thái thành công' };
  }
}

module.exports = new RoomService();