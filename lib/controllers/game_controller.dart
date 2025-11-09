import 'package:flutter/foundation.dart';
import '../models/game_progress_model.dart';
import '../models/challenge_model.dart';
import '../models/fruit_model.dart';
import '../services/storage_service.dart';

class GameController with ChangeNotifier {
  final StorageService _storageService;

  GameProgress _progress = GameProgress.initial();
  List<Challenge> _activeChallenges = [];
  bool _isLoading = true;

  GameProgress get progress => _progress;
  List<Challenge> get activeChallenges => _activeChallenges;
  bool get isLoading => _isLoading;

  GameController(this._storageService) {
    _initializeGame();
  }

  // Initialisation du jeu
  Future<void> _initializeGame() async {
    _isLoading = true;
    notifyListeners();

    // Charger la progression
    _progress = await _storageService.loadGameProgress();

    // Initialiser les défis actifs
    _activeChallenges = AppChallenges.initialChallenges
        .where((challenge) => !_progress.completedChallenges.contains(challenge.id))
        .toList();

    _isLoading = false;
    notifyListeners();
  }

  // Ajouter des points
  Future<void> addPoints(int points) async {
    _progress = _progress.copyWith(
      totalPoints: _progress.totalPoints + points,
      lastPlayed: DateTime.now(),
    );
    await _storageService.saveGameProgress(_progress);
    notifyListeners();
  }

  // Collectionner un fruit
  Future<void> collectFruit(String fruitId) async {
    final currentQuantity = _progress.fruitCollection[fruitId] ?? 0;
    final updatedCollection = Map<String, int>.from(_progress.fruitCollection);
    updatedCollection[fruitId] = currentQuantity + 1;

    _progress = _progress.copyWith(
      fruitCollection: updatedCollection,
      lastPlayed: DateTime.now(),
    );

    // Ajouter des points pour la collecte
    await addPoints(10);
    await _storageService.saveGameProgress(_progress);

    // Vérifier les défis liés aux fruits
    _checkFruitChallenges(fruitId);
  }

  // Débloquer un ice cream
  Future<void> unlockIceCream(String iceCreamId) async {
    if (!_progress.unlockedIceCreams.contains(iceCreamId)) {
      final updatedUnlocked = List<String>.from(_progress.unlockedIceCreams);
      updatedUnlocked.add(iceCreamId);

      _progress = _progress.copyWith(
        unlockedIceCreams: updatedUnlocked,
        lastPlayed: DateTime.now(),
      );

      await addPoints(50); // Points bonus pour déblocage
      await _storageService.saveGameProgress(_progress);
    }
  }

  // Compléter un défi
  Future<void> completeChallenge(String challengeId) async {
    if (!_progress.completedChallenges.contains(challengeId)) {
      final challenge = _activeChallenges.firstWhere(
            (c) => c.id == challengeId,
        orElse: () => AppChallenges.initialChallenges.firstWhere((c) => c.id == challengeId),
      );

      final updatedCompleted = List<String>.from(_progress.completedChallenges);
      updatedCompleted.add(challengeId);

      _progress = _progress.copyWith(
        completedChallenges: updatedCompleted,
        lastPlayed: DateTime.now(),
      );

      // Retirer le défi des défis actifs
      _activeChallenges.removeWhere((c) => c.id == challengeId);

      // Ajouter les points de récompense
      await addPoints(challenge.rewardPoints);
      await _storageService.saveGameProgress(_progress);

      notifyListeners();
    }
  }

  // Vérifier les défis liés aux fruits
  void _checkFruitChallenges(String fruitId) {
    for (final challenge in _activeChallenges) {
      if (challenge.type == ChallengeType.eatFruit) {
        final fruitCount = _progress.fruitCollection.values.fold(0, (sum, quantity) => sum + quantity);
        if (fruitCount >= challenge.target) {
          completeChallenge(challenge.id);
        }
      }
    }
  }
  Future<void> completeDailyReward(int points) async {
    await addPoints(points);
  }

  Future<void> completeMiniGame(int points) async {
    await addPoints(points);
  }
  // Réinitialiser la progression
  Future<void> resetProgress() async {
    await _storageService.resetAllData();
    _progress = GameProgress.initial();
    _activeChallenges = AppChallenges.initialChallenges;
    await _storageService.saveGameProgress(_progress);
    notifyListeners();
  }
}