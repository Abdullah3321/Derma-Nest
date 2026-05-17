class SkinAnalysis {
  final String skinType;
  final List<String> concerns;
  final String sensitivityLevel;
  final List<String> recommendedIngredients;
  final List<String> ingredientsToAvoid;
  final DateTime analysisDate;

  const SkinAnalysis({
    required this.skinType,
    required this.concerns,
    required this.sensitivityLevel,
    required this.recommendedIngredients,
    required this.ingredientsToAvoid,
    required this.analysisDate,
  });

  factory SkinAnalysis.fromApiJson(Map<String, dynamic> json) => SkinAnalysis(
        skinType: json['skinType'] as String,
        concerns: List<String>.from(json['concerns'] as List),
        sensitivityLevel: json['sensitivityLevel'] as String,
        recommendedIngredients:
            List<String>.from(json['recommendedIngredients'] as List),
        ingredientsToAvoid:
            List<String>.from(json['ingredientsToAvoid'] as List),
        analysisDate: DateTime.parse(json['analysisDate'] as String),
      );

  Map<String, dynamic> toJson() => {
        'skinType': skinType,
        'concerns': concerns,
        'sensitivityLevel': sensitivityLevel,
        'recommendedIngredients': recommendedIngredients,
        'ingredientsToAvoid': ingredientsToAvoid,
        'analysisDate': analysisDate.toIso8601String(),
      };

  factory SkinAnalysis.fromJson(Map<String, dynamic> json) => SkinAnalysis(
        skinType: json['skinType'] as String,
        concerns: List<String>.from(json['concerns'] as List),
        sensitivityLevel: json['sensitivityLevel'] as String,
        recommendedIngredients:
            List<String>.from(json['recommendedIngredients'] as List),
        ingredientsToAvoid:
            List<String>.from(json['ingredientsToAvoid'] as List),
        analysisDate: DateTime.parse(json['analysisDate'] as String),
      );
}

class AppUser {
  final String id;
  final String fullName;
  final String email;

  const AppUser({
    required this.id,
    required this.fullName,
    required this.email,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'email': email,
      };

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        id: json['id'] as String,
        fullName: json['fullName'] as String,
        email: json['email'] as String,
      );
}
