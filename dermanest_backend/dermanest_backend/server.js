const mongoose = require('mongoose');
require('dotenv').config();

const { createApp } = require('./app');

const app = createApp();
const PORT = process.env.PORT || 5000;
const HOST = process.env.HOST || '0.0.0.0';

mongoose
  .connect(process.env.MONGO_URI)
  .then(() => console.log('MongoDB Connected...'))
  .catch((err) => console.error('Database Connection Error:', err));

app.listen(PORT, HOST, () => {
  console.log(`Server is running on http://${HOST}:${PORT}`);
});

module.exports = app;
