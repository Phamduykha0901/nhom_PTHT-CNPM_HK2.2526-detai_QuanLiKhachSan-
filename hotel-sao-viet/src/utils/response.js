const sendSuccess = (res, data, message = 'Thành công', statusCode = 200, pagination = null) => {
  const resp = { success: true, message, data };
  if (pagination) resp.pagination = pagination; 
  return res.status(statusCode).json(resp);
};

const sendError = (res, message, statusCode = 500) => 
  res.status(statusCode).json({ success: false, message, data: null });

module.exports = { sendSuccess, sendError };