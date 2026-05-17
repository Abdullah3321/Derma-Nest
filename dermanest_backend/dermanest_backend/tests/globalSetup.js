const fs = require('fs');
const path = require('path');
const mongoose = require('mongoose');

const FLAG_FILE = path.join(__dirname, '.mongo-available');
const TEST_URI =
  process.env.MONGO_URI_TEST ||
  'mongodb://127.0.0.1:27017/dermanest_test';

module.exports = async () => {
  let available = false;
  try {
    await mongoose.connect(TEST_URI, { serverSelectionTimeoutMS: 4000 });
    available = true;
    await mongoose.disconnect();
  } catch {
    available = false;
  }
  fs.writeFileSync(FLAG_FILE, available ? '1' : '0');
};
