const CONCERN_LABELS = {
  acne: 'Acne & Breakouts',
  dryness: 'Dryness & Flakiness',
  oily: 'Oily & Shiny Skin',
  tone: 'Uneven Skin Tone',
  aging: 'Fine Lines & Aging',
  sensitive: 'Sensitivity & Redness',
};

function determineSkinType(answers) {
  const feeling = answers['2'];
  const midday = answers['3'];

  if (midday === 't_zone' || (feeling === 'normal' && midday === 'slightly_shiny')) {
    return 'Combination';
  }
  if (feeling === 'oily' || feeling === 'slightly_oily' || midday === 'all_shiny') {
    return 'Oily';
  }
  if (feeling === 'very_dry' || feeling === 'normal' && midday === 'matte') {
    return 'Dry';
  }
  if (answers['5'] === 'very_sensitive' || answers['5'] === 'moderate') {
    return 'Sensitive';
  }
  return 'Normal';
}

function buildConcerns(answers) {
  const concerns = [];
  const primary = answers['1'];
  if (primary && CONCERN_LABELS[primary]) {
    concerns.push(CONCERN_LABELS[primary]);
  }
  const breakouts = answers['4'];
  if (breakouts === 'sometimes' || breakouts === 'frequently') {
    if (!concerns.includes('Acne & Breakouts')) {
      concerns.push('Acne & Breakouts');
    }
  }
  if (answers['2'] === 'very_dry' && !concerns.includes('Dryness & Flakiness')) {
    concerns.push('Dryness & Flakiness');
  }
  if (answers['3'] === 'all_shiny' && !concerns.includes('Oily & Shiny Skin')) {
    concerns.push('Oily & Shiny Skin');
  }
  if (answers['5'] === 'very_sensitive' || answers['5'] === 'moderate') {
    if (!concerns.includes('Sensitivity & Redness')) {
      concerns.push('Sensitivity & Redness');
    }
  }
  return concerns.length ? concerns : ['General Skin Maintenance'];
}

function determineSensitivity(answers) {
  const level = answers['5'];
  const map = {
    not_sensitive: 'Low',
    slightly: 'Mild',
    moderate: 'Moderate',
    very_sensitive: 'High',
  };
  return map[level] || 'Moderate';
}

function buildRecommendations(skinType, concerns, sensitivity) {
  const recommended = new Set(['Hyaluronic Acid']);

  if (skinType === 'Oily' || concerns.some((c) => c.includes('Acne'))) {
    recommended.add('Niacinamide');
    recommended.add('Salicylic Acid');
  }
  if (skinType === 'Dry' || concerns.some((c) => c.includes('Dryness'))) {
    recommended.add('Ceramides');
    recommended.add('Squalane');
  }
  if (concerns.some((c) => c.includes('Tone') || c.includes('Aging'))) {
    recommended.add('Vitamin C');
    recommended.add('Retinol');
  }
  if (sensitivity === 'High' || sensitivity === 'Moderate') {
    recommended.add('Centella Asiatica');
    recommended.add('Aloe Vera');
  } else {
    recommended.add('Vitamin C');
  }

  const avoid = ['Fragrance'];
  if (sensitivity === 'High' || sensitivity === 'Moderate') {
    avoid.push('Alcohol', 'Essential Oils', 'Sodium Lauryl Sulfate');
  }
  if (skinType === 'Sensitive') {
    avoid.push('Retinol', 'Strong Acids');
  }
  if (concerns.some((c) => c.includes('Acne'))) {
    avoid.push('Comedogenic Oils');
  }

  return {
    recommendedIngredients: [...recommended],
    ingredientsToAvoid: [...new Set(avoid)],
  };
}

function analyzeSkinAnswers(answers) {
  const skinType = determineSkinType(answers);
  const concerns = buildConcerns(answers);
  const sensitivityLevel = determineSensitivity(answers);
  const { recommendedIngredients, ingredientsToAvoid } = buildRecommendations(
    skinType,
    concerns,
    sensitivityLevel
  );

  return {
    skinType,
    concerns,
    sensitivityLevel,
    recommendedIngredients,
    ingredientsToAvoid,
    analysisDate: new Date(),
  };
}

module.exports = { analyzeSkinAnswers };
