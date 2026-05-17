const express = require('express');
const SkinAnalysis = require('../models/SkinAnalysis');
const authMiddleware = require('../middleware/auth');
const { analyzeSkinAnswers } = require('../utils/skinAnalyzer');

const router = express.Router();
const dbReady = require('../middleware/dbReady');

router.use(dbReady);
router.use(authMiddleware);

function normalizeAnswers(raw) {
  if (!raw || typeof raw !== 'object') {
    return null;
  }
  const normalized = {};
  for (const [key, value] of Object.entries(raw)) {
    if (typeof value === 'string' && value.trim()) {
      normalized[String(key)] = value.trim();
    }
  }
  const requiredKeys = ['1', '2', '3', '4', '5', '6', '7'];
  const hasAll = requiredKeys.every((k) => normalized[k]);
  return hasAll ? normalized : null;
}

router.post('/analyze', async (req, res) => {
  try {
    const answers = normalizeAnswers(req.body.answers);
    if (!answers) {
      return res.status(400).json({
        message: 'Please answer all 7 skin questions before analyzing.',
      });
    }

    const result = analyzeSkinAnswers(answers);
    const record = await SkinAnalysis.create({
      userId: req.userId,
      answers,
      ...result,
    });

    res.status(201).json({
      message: 'Skin analysis complete',
      analysis: formatAnalysis(record),
    });
  } catch (error) {
    res.status(500).json({ message: 'Server Error', error: error.message });
  }
});

router.get('/latest', async (req, res) => {
  try {
    const record = await SkinAnalysis.findOne({ userId: req.userId })
      .sort({ analysisDate: -1 })
      .lean();

    if (!record) {
      return res.status(404).json({ message: 'No skin analysis found yet' });
    }

    res.json({ analysis: formatAnalysis(record) });
  } catch (error) {
    res.status(500).json({ message: 'Server Error', error: error.message });
  }
});

function formatAnalysis(record) {
  const answersObj = record.answers instanceof Map
    ? Object.fromEntries(record.answers)
    : record.answers;

  return {
    id: record._id.toString(),
    skinType: record.skinType,
    concerns: record.concerns,
    sensitivityLevel: record.sensitivityLevel,
    recommendedIngredients: record.recommendedIngredients,
    ingredientsToAvoid: record.ingredientsToAvoid,
    analysisDate: record.analysisDate,
    answers: answersObj,
  };
}

module.exports = router;
