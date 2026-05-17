const mongoose = require('mongoose');

const skinAnalysisSchema = new mongoose.Schema({
  userId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true,
    index: true,
  },
  answers: {
    type: Map,
    of: String,
    required: true,
  },
  skinType: { type: String, required: true },
  concerns: [{ type: String }],
  sensitivityLevel: { type: String, required: true },
  recommendedIngredients: [{ type: String }],
  ingredientsToAvoid: [{ type: String }],
  analysisDate: { type: Date, default: Date.now },
});

module.exports = mongoose.model('SkinAnalysis', skinAnalysisSchema);
