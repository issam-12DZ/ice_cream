import 'package:flutter/material.dart';
import 'package:ice_cream/models/daily_reward_model.dart';
import 'package:provider/provider.dart';
import '../../controllers/game_controller.dart';
import '../../services/daily_reward_service.dart';
import '../../utils/constants.dart';

class DailyRewardsScreen extends StatefulWidget {
  const DailyRewardsScreen({super.key});

  @override
  State<DailyRewardsScreen> createState() => _DailyRewardsScreenState();
}

class _DailyRewardsScreenState extends State<DailyRewardsScreen> {
  final DailyRewardService _rewardService = DailyRewardService();
  late Future<DailyRewardProgress> _progressFuture;
  bool _isClaiming = false;

  @override
  void initState() {
    super.initState();
    _progressFuture = _rewardService.getProgress();
  }

  void _refreshProgress() {
    setState(() {
      _progressFuture = _rewardService.getProgress();
    });
  }

  Future<void> _claimReward(DailyReward reward) async {
    if (_isClaiming) return;

    setState(() {
      _isClaiming = true;
    });

    try {
      final progress = await _rewardService.claimReward(reward.day, reward.points);

      final gameController = context.read<GameController>();
      await gameController.addPoints(reward.points);

      // Mettre à jour l'affichage
      _refreshProgress();

      // Afficher un message de succès
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('+${reward.points} نقطة! ${reward.titleAr}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطأ: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isClaiming = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('المكافآت اليومية'),
        backgroundColor: Colors.amber,
      ),
      body: FutureBuilder<DailyRewardProgress>(
        future: _progressFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 50, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text('خطأ في تحميل المكافآت'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _refreshProgress,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          final progress = snapshot.data!;
          final canClaim = !_isSameDay(progress.lastClaimDate, DateTime.now());

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // En-tête avec statistiques
                _buildHeader(progress, canClaim),
                const SizedBox(height: 20),

                // Grille des récompenses
                Expanded(
                  child: _buildRewardsGrid(progress, canClaim),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(DailyRewardProgress progress, bool canClaim) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'المكافآت اليومية',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('التكرار', '${progress.currentStreak} أيام'),
                _buildStatItem('المجموع', '${progress.totalDaysClaimed} يوم'),
                _buildStatItem('الحالة', canClaim ? 'متاحة' : 'مأخوذة'),
              ],
            ),
            const SizedBox(height: 10),
            if (!canClaim)
              const Text(
                'عد غداً للمكافأة التالية!',
                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              )
            else
              const Text(
                'يمكنك المطالبة بمكافأة اليوم!',
                style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildRewardsGrid(DailyRewardProgress progress, bool canClaim) {
    final rewards = DailyRewardService.weeklyRewards;

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: rewards.length,
      itemBuilder: (context, index) {
        final reward = rewards[index];
        final isClaimed = progress.claimedDays.contains(reward.day);
        final isAvailable = canClaim && !isClaimed && reward.day == progress.totalDaysClaimed + 1;

        return _buildRewardCard(reward, isClaimed, isAvailable);
      },
    );
  }

  Widget _buildRewardCard(DailyReward reward, bool isClaimed, bool isAvailable) {
    return Card(
      elevation: 4,
      color: isClaimed ? Colors.green.shade50 :
      isAvailable ? Colors.amber.shade50 : Colors.grey.shade100,
      child: InkWell(
        onTap: isAvailable ? () => _claimReward(reward) : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Jour
              Text(
                'اليوم ${reward.day}',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Icône
              Text(
                reward.icon,
                style: const TextStyle(fontSize: 30),
              ),
              const SizedBox(height: 8),

              // Points
              Text(
                '+${reward.points}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 4),

              // Titre
              Text(
                reward.titleAr,
                style: const TextStyle(fontSize: 10),
                textAlign: TextAlign.center,
                maxLines: 2,
              ),

              // Statut
              if (isClaimed)
                const Icon(Icons.check_circle, color: Colors.green, size: 16)
              else if (isAvailable)
                const Icon(Icons.card_giftcard, color: Colors.amber, size: 16)
              else
                const Icon(Icons.lock, color: Colors.grey, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}