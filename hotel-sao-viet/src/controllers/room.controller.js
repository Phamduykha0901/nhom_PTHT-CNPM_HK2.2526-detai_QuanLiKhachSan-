const roomService = require('../services/room.service');
const { sendSuccess } = require('../utils/response');

const createRoomType = async (req, res, next) => {
  try {
    const data = await roomService.createRoomType(req.body);
    sendSuccess(res, data, 'Tạo loại phòng thành công', 201);
  } catch (err) { next(err); }
};

const getRoomTypes = async (req, res, next) => {
  try {
    const types = await roomService.getRoomTypes();
    sendSuccess(res, types, 'Lấy danh sách loại phòng thành công');
  } catch (err) { next(err); }
};

const createRoom = async (req, res, next) => {
  try {
    const data = await roomService.createRoom(req.body);
    sendSuccess(res, data, 'Tạo phòng thành công', 201);
  } catch (err) { next(err); }
};

const getRooms = async (req, res, next) => {
  try {
    const filters = {
      branchId : req.query.branchId  ? parseInt(req.query.branchId)   : null,
      status   : req.query.status    !== undefined && req.query.status !== ''
                   ? parseInt(req.query.status) : null,
      floor    : req.query.floor     ? parseInt(req.query.floor)       : null,
      typeId   : req.query.typeId    ? parseInt(req.query.typeId)      : null,
      bedType  : req.query.bedType   || null,                          
      priceMin : req.query.priceMin  ? parseFloat(req.query.priceMin)  : null, 
      priceMax : req.query.priceMax  ? parseFloat(req.query.priceMax)  : null, 
      page     : Math.max(1, parseInt(req.query.page)  || 1),
      limit    : Math.min(100, parseInt(req.query.limit) || 20),
    };
    const { rooms, pagination } = await roomService.getAllRooms(filters);
    sendSuccess(res, rooms, 'Lấy danh sách phòng thành công', 200, pagination);
  } catch (err) { next(err); }
};

const getAvailableRooms = async (req, res, next) => {
  try {
    const { branchId, typeId, checkinDate, checkoutDate } = req.query;
    const rooms = await roomService.getAvailableRooms({ branchId, typeId, checkinDate, checkoutDate });
    sendSuccess(res, rooms, 'Tìm phòng trống thành công');
  } catch (err) { next(err); }
};

const updateRoom = async (req, res, next) => {
  try {
    const data = await roomService.updateRoom(req.params.id, req.body);
    sendSuccess(res, data, 'Cập nhật thông tin phòng thành công');
  } catch (err) { next(err); }
};

const updateStatus = async (req, res, next) => {
  try {
    const { newStatus, currentVersion } = req.body;
    const data = await roomService.updateRoomStatus(req.params.id, newStatus, currentVersion);
    sendSuccess(res, data, 'Cập nhật trạng thái thành công');
  } catch (err) { next(err); }
};

module.exports = { getRooms, getAvailableRooms, updateStatus, createRoomType, getRoomTypes, createRoom, updateRoom };