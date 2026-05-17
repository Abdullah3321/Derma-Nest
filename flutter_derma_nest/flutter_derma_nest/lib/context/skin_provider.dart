import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../models/skin_analysis.dart';
import '../services/api_client.dart';

class SkinProvider extends ChangeNotifier {
  SkinAnalysis? _skinAnalysis;
  Map<String, String>? _pendingAnswers;
  bool _isAnalyzing = false;

  SkinAnalysis? get skinAnalysis => _skinAnalysis;
  bool get isAnalyzing => _isAnalyzing;
  bool get hasPendingAnswers => _pendingAnswers != null;

  static const _key = 'dermanest_skin_analysis';

  SkinProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_key);
    if (stored != null) {
      _skinAnalysis =
          SkinAnalysis.fromJson(jsonDecode(stored) as Map<String, dynamic>);
      notifyListeners();
    }
  }

  void setPendingAnswers(Map<int, String> answers) {
    _pendingAnswers = {
      for (final entry in answers.entries) entry.key.toString(): entry.value,
    };
  }

  Future<void> submitAnalysis() async {
    if (_pendingAnswers == null || _pendingAnswers!.length < 7) {
      throw Exception('Please complete all skin questions first.');
    }

    _isAnalyzing = true;
    notifyListeners();

    try {
      final data = await ApiClient.postJson('${ApiConfig.skinBase}/analyze', {
        'answers': _pendingAnswers,
      });

      final analysisJson = data['analysis'] as Map<String, dynamic>;
      final analysis = SkinAnalysis.fromApiJson(analysisJson);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(analysis.toJson()));

      _skinAnalysis = analysis;
      _pendingAnswers = null;
    } finally {
      _isAnalyzing = false;
      notifyListeners();
    }
  }

  Future<void> fetchLatest() async {
    try {
      final data = await ApiClient.getJson('${ApiConfig.skinBase}/latest');
      final analysisJson = data['analysis'] as Map<String, dynamic>;
      final analysis = SkinAnalysis.fromApiJson(analysisJson);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(analysis.toJson()));

      _skinAnalysis = analysis;
      notifyListeners();
    } on ApiException catch (e) {
      if (e.statusCode != 404) rethrow;
    }
  }

  Future<void> setSkinAnalysis(SkinAnalysis analysis) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(analysis.toJson()));
    _skinAnalysis = analysis;
    notifyListeners();
  }

  Future<void> clearAnalysis() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    _skinAnalysis = null;
    _pendingAnswers = null;
    notifyListeners();
  }
}
