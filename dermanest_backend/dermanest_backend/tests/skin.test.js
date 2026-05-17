require('./setup');
const request = require('supertest');
const { createApp } = require('../app');
const { describeIfMongo } = require('./helpers');

const app = createApp();

const sampleUser = {
  name: 'Skin Tester',
  email: 'skin@example.com',
  password: 'password123',
};

const fullAnswers = {
  '1': 'acne',
  '2': 'slightly_oily',
  '3': 't_zone',
  '4': 'sometimes',
  '5': 'moderate',
  '6': 'good',
  '7': 'good',
};

async function signupAndGetToken() {
  const res = await request(app).post('/api/auth/signup').send(sampleUser);
  return res.body.token;
}

describeIfMongo('Skin API', () => {
  test('POST /api/skin/analyze requires auth', async () => {
    const res = await request(app)
      .post('/api/skin/analyze')
      .send({ answers: fullAnswers });
    expect(res.status).toBe(401);
  });

  test('POST /api/skin/analyze rejects incomplete answers', async () => {
    const token = await signupAndGetToken();
    const res = await request(app)
      .post('/api/skin/analyze')
      .set('Authorization', `Bearer ${token}`)
      .send({ answers: { '1': 'acne' } });
    expect(res.status).toBe(400);
  });

  test('POST /api/skin/analyze returns analysis', async () => {
    const token = await signupAndGetToken();
    const res = await request(app)
      .post('/api/skin/analyze')
      .set('Authorization', `Bearer ${token}`)
      .send({ answers: fullAnswers });
    expect(res.status).toBe(201);
    expect(res.body.analysis.skinType).toBeDefined();
    expect(res.body.analysis.concerns.length).toBeGreaterThan(0);
    expect(res.body.analysis.recommendedIngredients.length).toBeGreaterThan(0);
  });

  test('GET /api/skin/latest returns saved analysis', async () => {
    const token = await signupAndGetToken();
    await request(app)
      .post('/api/skin/analyze')
      .set('Authorization', `Bearer ${token}`)
      .send({ answers: fullAnswers });

    const res = await request(app)
      .get('/api/skin/latest')
      .set('Authorization', `Bearer ${token}`);
    expect(res.status).toBe(200);
    expect(res.body.analysis.skinType).toBeDefined();
  });

  test('GET /api/skin/latest returns 404 when none exists', async () => {
    const token = await signupAndGetToken();
    const res = await request(app)
      .get('/api/skin/latest')
      .set('Authorization', `Bearer ${token}`);
    expect(res.status).toBe(404);
  });
});
