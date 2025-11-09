import 'package:flutter/material.dart';
import 'package:ice_cream/models/challenge_model.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:ice_cream/controllers/game_controller.dart';
import 'package:ice_cream/models/game_progress_model.dart';
import 'package:ice_cream/utils/constants.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameController = context.watch<GameController>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        backgroundColor: AppColors.primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: gameController.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildProfileContent(gameController.progress),
    );
  }

  Widget _buildProfileContent(GameProgress progress) {
    final totalFruits = progress.fruitCollection.values.fold(0, (sum, quantity) => sum + quantity);
    final levelProgress = (progress.totalPoints % 1000) / 1000.0;
    final nextLevelPoints = 1000 - (progress.totalPoints % 1000);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Carte de profil
          _buildProfileCard(progress, totalFruits),
          const SizedBox(height: 20),

          // Progression du niveau
          _buildLevelProgress(progress, levelProgress, nextLevelPoints),
          const SizedBox(height: 20),

          // Statistiques
          _buildStatisticsGrid(progress, totalFruits),
          const SizedBox(height: 20),

          // Dernières réalisations
          _buildRecentAchievements(progress),
        ],
      ),
    );
  }

  Widget _buildProfileCard(GameProgress progress, int totalFruits) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primaryColor, AppColors.secondaryColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: const Icon(
                Icons.person,
                size: 40,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(width: 20),

            // Informations
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'المستكشف الصغير',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'المستوى ${progress.level}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '$totalFruits فاكهة مجمعة',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelProgress(GameProgress progress, double levelProgress, int nextLevelPoints) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'تقدم المستوى',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${progress.totalPoints} نقطة',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearPercentIndicator(
              animation: true,
              lineHeight: 20,
              animationDuration: 1000,
              percent: levelProgress,
              center: Text(
                "${(levelProgress * 100).toStringAsFixed(1)}%",
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                ),
              ),
              barRadius: const Radius.circular(10),
              progressColor: AppColors.primaryColor,
              backgroundColor: Colors.grey.shade300,
            ),
            const SizedBox(height: 8),
            Text(
              '${nextLevelPoints} نقطة متبقية للレベル ${progress.level + 1}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticsGrid(GameProgress progress, int totalFruits) {
    final stats = [
      {'label': 'الفواكه المجمعة', 'value': totalFruits.toString(), 'icon': Icons.eco, 'color': Colors.green},
      {'label': 'الآيس كريم المصنوع', 'value': progress.unlockedIceCreams.length.toString(), 'icon': Icons.icecream, 'color': Colors.orange},
      {'label': 'التحديات المكتملة', 'value': progress.completedChallenges.length.toString(), 'icon': Icons.emoji_events, 'color': Colors.amber},
      {'label': 'أيام اللعب', 'value': '${DateTime.now().difference(progress.lastPlayed).inDays + 1}', 'icon': Icons.calendar_today, 'color': Colors.blue},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.2,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(stat['icon'] as IconData, color: stat['color'] as Color, size: 30),
                const SizedBox(height: 8),
                Text(
                  stat['value'] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat['label'] as String,
                  style: const TextStyle(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRecentAchievements(GameProgress progress) {
    final recentAchievements = progress.completedChallenges.take(3).toList();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'آخر الإنجازات',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            if (recentAchievements.isEmpty)
              const Text(
                'لا توجد إنجازات بعد. ابدأ باللعب!',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              )
            else
              Column(
                children: recentAchievements.map((achievementId) {
                  final challenge = AppChallenges.initialChallenges.firstWhere(
                        (c) => c.id == achievementId,
                    orElse: () => AppChallenges.initialChallenges.first,
                  );
                  return ListTile(
                    leading: const Icon(Icons.emoji_events, color: Colors.amber),
                    title: Text(challenge.titleAr),
                    subtitle: Text(challenge.descriptionAr),
                    trailing: Text('+${challenge.rewardPoints}'),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}