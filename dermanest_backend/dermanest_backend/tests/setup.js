const mongoose = require('mongoose');
const { mongoAvailable } = require('./helpers');

const TEST_URI =
  process.env.MONGO_URI_TEST ||
  'mongodb://127.0.0.1:27017/dermanest_test';

beforeAll(async () => {
  if (!mongoAvailable) return;
  process.env.JWT_SECRET = process.env.JWT_SECRET || 'test-jwt-secret';
  await mongoose.connect(TEST_URI, { serverSelectionTimeoutMS: 5000 });
});

afterEach(async () => {
  if (!mongoAvailable || mongoose.connection.readyState !== 1) return;
  const collections = mongoose.connection.collections;
  for (const key of Object.keys(collections)) {
    await collections[key].deleteMany({});
  }
});

afterAll(async () => {
  if (mongoose.connection.readyState === 1) {
    await mongoose.disconnect();
  }
});
