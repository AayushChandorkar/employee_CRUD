const logger = require('../utils/logger');

const errorHandler = (err, req, res, next) => {
  const statusCode = err.statusCode || 500;
  const message = err.isOperational
    ? err.message
    : 'Something went wrong. Please try again.';

  if (!err.isOperational) {
    logger.error(`[${req.method}] ${req.path} → ${err.message}\n${err.stack}`);
  } else {
    logger.warn(`[${req.method}] ${req.path} → ${statusCode}: ${err.message}`);
  }

  res.status(statusCode).json({ success: false, error: message });
};

module.exports = errorHandler;
