const mongoose = require('mongoose');

function dbReady(req, res, next) {
  if (mongoose.connection.readyState === 1) {
    return next();
  }
  return res.status(503).json({
    message: 'Database unavailable. Please start MongoDB and try again.',
  });
}

module.exports = dbReady;
