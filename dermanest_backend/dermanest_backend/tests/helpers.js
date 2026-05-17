const fs = require('fs');
const path = require('path');

const flagPath = path.join(__dirname, '.mongo-available');
const mongoAvailable =
  fs.existsSync(flagPath) && fs.readFileSync(flagPath, 'utf8').trim() === '1';

module.exports = {
  mongoAvailable,
  describeIfMongo: mongoAvailable ? describe : describe.skip,
};
