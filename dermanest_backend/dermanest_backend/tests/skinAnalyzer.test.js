const { analyzeSkinAnswers } = require('../utils/skinAnalyzer');

const fullAnswers = {
  '1': 'acne',
  '2': 'slightly_oily',
  '3': 't_zone',
  '4': 'sometimes',
  '5': 'moderate',
  '6': 'good',
  '7': 'good',
};

describe('skinAnalyzer', () => {
  test('produces complete analysis object', () => {
    const result = analyzeSkinAnswers(fullAnswers);
    expect(result.skinType).toBe('Combination');
    expect(result.concerns).toContain('Acne & Breakouts');
    expect(result.sensitivityLevel).toBe('Moderate');
    expect(result.recommendedIngredients.length).toBeGreaterThan(0);
    expect(result.ingredientsToAvoid.length).toBeGreaterThan(0);
    expect(result.analysisDate).toBeInstanceOf(Date);
  });
});
