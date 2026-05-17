require('./setup');
const request = require('supertest');
const { createApp } = require('../app');
const { describeIfMongo } = require('./helpers');

const app = createApp();

const sampleUser = {
  name: 'Test User',
  email: 'test@example.com',
  password: 'password123',
};

describeIfMongo('Auth API', () => {
  test('GET /api/health returns ok', async () => {
    const res = await request(app).get('/api/health');
    expect(res.status).toBe(200);
    expect(res.body.status).toBe('ok');
  });

  test('POST /api/auth/signup creates user with token', async () => {
    const res = await request(app).post('/api/auth/signup').send(sampleUser);
    expect(res.status).toBe(201);
    expect(res.body.token).toBeDefined();
    expect(res.body.user.email).toBe(sampleUser.email);
  });

  test('POST /api/auth/signup rejects duplicate email', async () => {
    await request(app).post('/api/auth/signup').send(sampleUser);
    const res = await request(app).post('/api/auth/signup').send(sampleUser);
    expect(res.status).toBe(400);
    expect(res.body.message).toMatch(/already exists/i);
  });

  test('POST /api/auth/login returns token', async () => {
    await request(app).post('/api/auth/signup').send(sampleUser);
    const res = await request(app).post('/api/auth/login').send({
      email: sampleUser.email,
      password: sampleUser.password,
    });
    expect(res.status).toBe(200);
    expect(res.body.token).toBeDefined();
    expect(res.body.user.name).toBe(sampleUser.name);
  });

  test('POST /api/auth/login rejects wrong password', async () => {
    await request(app).post('/api/auth/signup').send(sampleUser);
    const res = await request(app).post('/api/auth/login').send({
      email: sampleUser.email,
      password: 'wrongpassword',
    });
    expect(res.status).toBe(400);
  });

  test('GET /api/auth/me requires auth', async () => {
    const res = await request(app).get('/api/auth/me');
    expect(res.status).toBe(401);
  });

  test('GET /api/auth/me returns user when authenticated', async () => {
    const signup = await request(app).post('/api/auth/signup').send(sampleUser);
    const res = await request(app)
      .get('/api/auth/me')
      .set('Authorization', `Bearer ${signup.body.token}`);
    expect(res.status).toBe(200);
    expect(res.body.user.email).toBe(sampleUser.email);
  });
});
