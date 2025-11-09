import 'package:shared_preferences/shared_preferences.dart';
import '../models/daily_reward_model.dart';

class DailyRewardService {
  static const String _keyRewardProgress = 'daily_reward_progress';
  static const String _keyLastClaimDate = 'last_claim_date';
  static const String _keyCurrentStreak = 'current_streak';
  static const String _keyTotalDaysClaimed = 'total_days_claimed';
  static const String _keyClaimedDays = 'claimed_days';

  Future<DailyRewardProgress> getProgress() async {
    final prefs = await SharedPreferences.getInstance();

    final lastClaim = prefs.getString(_keyLastClaimDate);
    final currentStreak = prefs.getInt(_keyCurrentStreak) ?? 0;
    final totalDaysClaimed = prefs.getInt(_keyTotalDaysClaimed) ?? 0;
    final claimedDaysString = prefs.getStringList(_keyClaimedDays) ?? [];

    return DailyRewardProgress(
      lastClaimDate: lastClaim != null ? DateTime.parse(lastClaim) : DateTime(2000),
      currentStreak: currentStreak,
      totalDaysClaimed: totalDaysClaimed,
      claimedDays: claimedDaysString.map(int.parse).toList(),
    );
  }

  Future<bool> canClaimReward() async {
    final progress = await getProgress();
    final now = DateTime.now();

    // Vérifier si déjà réclamé aujourd'hui
    if (_isSameDay(progress.lastClaimDate, now)) {
      return false;
    }

    return true;
  }

  Future<DailyRewardProgress> claimReward(int day, int points) async {
    final progress = await getProgress();
    final now = DateTime.now();

    // Vérifier si peut réclamer
    if (!await canClaimReward()) {
      throw Exception('Récompense déjà réclamée aujourd\'hui');
    }

    // Calculer le streak
    final isConsecutive = _isConsecutiveDay(progress.lastClaimDate, now);
    final newStreak = isConsecutive ? progress.currentStreak + 1 : 1;

    final newClaimedDays = List<int>.from(progress.claimedDays)..add(day);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastClaimDate, now.toIso8601String());
    await prefs.setInt(_keyCurrentStreak, newStreak);
    await prefs.setInt(_keyTotalDaysClaimed, progress.totalDaysClaimed + 1);
    await prefs.setStringList(_keyClaimedDays, newClaimedDays.map((d) => d.toString()).toList());

    return DailyRewardProgress(
      lastClaimDate: now,
      currentStreak: newStreak,
      totalDaysClaimed: progress.totalDaysClaimed + 1,
      claimedDays: newClaimedDays,
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isConsecutiveDay(DateTime last, DateTime current) {
    final yesterday = current.subtract(const Duration(days: 1));
    return _isSameDay(last, yesterday);
  }

  // Récompenses prédéfinies pour 7 jours
  static List<DailyReward> get weeklyRewards => [
    DailyReward(
      day: 1,
      points: 10,
      title: 'Welcome Reward',
      titleAr: 'مكافأة ترحيب',
      description: 'Start your healthy journey!',
      descriptionAr: 'ابدأ رحلتك الصحية!',
      icon: '🎁',
    ),
    DailyReward(
      day: 2,
      points: 15,
      title: 'Fruit Explorer',
      titleAr: 'مستكشف الفواكه',
      description: 'Keep exploring fruits!',
      descriptionAr: 'استمر في استكشاف الفواكه!',
      icon: '🍎',
    ),
    DailyReward(
      day: 3,
      points: 20,
      title: 'Healthy Chef',
      titleAr: 'طاهٍ صحي',
      description: 'You\'re becoming a master chef!',
      descriptionAr: 'أنت تصبح طاهياً ماهراً!',
      icon: '👨‍🍳',
    ),
    DailyReward(
      day: 4,
      points: 25,
      title: 'Nutrition Expert',
      titleAr: 'خبير التغذية',
      description: 'Learning about nutrition!',
      descriptionAr: 'تتعلم عن التغذية!',
      icon: '📚',
    ),
    DailyReward(
      day: 5,
      points: 30,
      title: 'Ice Cream Master',
      titleAr: 'سيد الآيس كريم',
      description: 'Creating amazing ice creams!',
      descriptionAr: 'تصنع آيس كريم رائع!',
      icon: '🍦',
    ),
    DailyReward(
      day: 6,
      points: 40,
      title: 'Health Champion',
      titleAr: 'بطل الصحة',
      description: 'Almost a full week!',
      descriptionAr: 'أسبوع كامل تقريباً!',
      icon: '🏆',
    ),
    DailyReward(
      day: 7,
      points: 50,
      title: 'Weekly Champion',
      titleAr: 'بطل الأسبوع',
      description: 'Perfect week completed!',
      descriptionAr: 'أسبوع مثالي مكتمل!',
      icon: '⭐',
    ),
  ];
}