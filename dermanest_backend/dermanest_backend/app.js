const express = require('express');
const cors = require('cors');

function createApp() {
  const app = express();

  app.use(express.json());
  app.use(cors());

  app.get('/', (req, res) => {
    res.send('DermaNest Backend Is Running!');
  });

  app.get('/api/health', (req, res) => {
    res.json({ status: 'ok', service: 'dermanest-backend' });
  });

  app.use('/api/auth', require('./routes/auth'));
  app.use('/api/skin', require('./routes/skin'));

  app.use((req, res) => {
    res.status(404).json({ message: 'Route not found' });
  });

  app.use((err, req, res, next) => {
    console.error(err);
    res.status(500).json({ message: 'Internal server error' });
  });

  return app;
}

module.exports = { createApp };
