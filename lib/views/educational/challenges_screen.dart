import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:ice_cream/controllers/game_controller.dart';
import 'package:ice_cream/models/challenge_model.dart';
import 'package:ice_cream/utils/constants.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameController = context.watch<GameController>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('التحديات'),
        backgroundColor: Colors.purple,
      ),
      body: gameController.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildChallengesContent(gameController),
    );
  }

  Widget _buildChallengesContent(GameController gameController) {
    final completedCount = gameController.progress.completedChallenges.length;
    final totalCount = AppChallenges.initialChallenges.length;
    final double progress = totalCount > 0 ? completedCount / totalCount : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Progression générale
          Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'تقدم التحديات',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 8,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          progress == 1.0 ? Colors.amber : Colors.purple,
                        ),
                      ),
                      Text(
                        '$completedCount/$totalCount',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    progress == 1.0 ? '🎉 جميع التحديات مكتملة!' : 'استمر في اللعب!',
                    style: TextStyle(
                      fontSize: 14,
                      color: progress == 1.0 ? Colors.green : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Liste des défis
          ...AppChallenges.initialChallenges.map((challenge) {
            final isCompleted = gameController.progress.completedChallenges.contains(challenge.id);
            return _buildChallengeCard(challenge, isCompleted, gameController);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildChallengeCard(Challenge challenge, bool isCompleted, GameController gameController) {
    int currentProgress = 0;

    // Calculer la progression actuelle basée sur le type de défi
    switch (challenge.type) {
      case ChallengeType.eatFruit:
        currentProgress = gameController.progress.fruitCollection.values.fold(0, (sum, quantity) => sum + quantity);
        break;
      case ChallengeType.makeIceCream:
        currentProgress = gameController.progress.unlockedIceCreams.length;
        break;
      case ChallengeType.completeSong:
        currentProgress = gameController.progress.completedChallenges.contains('3') ? 1 : 0;
        break;
      case ChallengeType.dailyStreak:
      // Simulation d'une séquence de 3 jours
        currentProgress = 1; // À implémenter avec un suivi quotidien réel
        break;
      default:
        currentProgress = 0;
    }

    if (currentProgress > challenge.target) currentProgress = challenge.target;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isCompleted ? Colors.green : Colors.grey.shade300,
          width: isCompleted ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Icône du défi
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isCompleted ? Colors.green.shade100 : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getChallengeIcon(challenge.type),
                color: isCompleted ? Colors.green : Colors.grey,
              ),
            ),
            const SizedBox(width: 15),

            // Détails du défi
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    challenge.titleAr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.green : AppColors.textColor,
                      decoration: isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    challenge.descriptionAr,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: currentProgress / challenge.target.toDouble(),
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isCompleted ? Colors.green : AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$currentProgress/${challenge.target}',
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),

            // Récompense
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isCompleted ? Colors.amber.shade100 : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '+${challenge.rewardPoints}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.amber.shade800 : Colors.grey,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.emoji_events,
                    size: 16,
                    color: isCompleted ? Colors.amber.shade800 : Colors.grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getChallengeIcon(ChallengeType type) {
    switch (type) {
      case ChallengeType.eatFruit:
        return Icons.eco;
      case ChallengeType.makeIceCream:
        return Icons.icecream;
      case ChallengeType.learnRecipe:
        return Icons.menu_book;
      case ChallengeType.completeSong:
        return Icons.music_note;
      case ChallengeType.dailyStreak:
        return Icons.calendar_today;
      default:
        return Icons.flag;
    }
  }
}