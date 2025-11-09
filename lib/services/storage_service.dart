import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/game_progress_model.dart';

class StorageService {
  static const String _keyGameProgress = 'game_progress';
  static const String _keyUserSettings = 'user_settings';
  static const String _keyUnlockedAchievements = 'unlocked_achievements';

  // Sauvegarder la progression du jeu
  Future<void> saveGameProgress(GameProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    final progressJson = jsonEncode(progress.toJson());
    await prefs.setString(_keyGameProgress, progressJson);
  }

  // Charger la progression du jeu
  Future<GameProgress> loadGameProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final progressJson = prefs.getString(_keyGameProgress);

    if (progressJson != null) {
      final progressMap = jsonDecode(progressJson) as Map<String, dynamic>;
      return GameProgress.fromJson(progressMap);
    }

    // Retourner une progression vierge si aucune sauvegarde
    return GameProgress.initial();
  }

  // Sauvegarder les paramètres utilisateur
  Future<void> saveUserSettings(Map<String, dynamic> settings) async {
    final prefs = await SharedPreferences.getInstance();
    final settingsJson = jsonEncode(settings);
    await prefs.setString(_keyUserSettings, settingsJson);
  }

  // Charger les paramètres utilisateur
  Future<Map<String, dynamic>> loadUserSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final settingsJson = prefs.getString(_keyUserSettings);

    if (settingsJson != null) {
      return jsonDecode(settingsJson) as Map<String, dynamic>;
    }

    // Retourner des paramètres par défaut
    return {
      'musicVolume': 1.0,
      'effectsVolume': 1.0,
      'language': 'ar',
      'notifications': true,
    };
  }

  // Sauvegarder les succès débloqués
  Future<void> saveUnlockedAchievements(List<String> achievementIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyUnlockedAchievements, achievementIds);
  }

  // Charger les succès débloqués
  Future<List<String>> loadUnlockedAchievements() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyUnlockedAchievements) ?? [];
  }

  // Réinitialiser toutes les données
  Future<void> resetAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyGameProgress);
    await prefs.remove(_keyUserSettings);
    await prefs.remove(_keyUnlockedAchievements);
  }
}