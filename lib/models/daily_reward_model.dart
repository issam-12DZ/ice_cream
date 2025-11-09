class DailyReward {
  final int day;
  final int points;
  final String title;
  final String titleAr;
  final String description;
  final String icon;
  final bool isClaimed;
 final String descriptionAr;
  const DailyReward({
    required this.day,
    required this.points,
    required this.title,
    required this.titleAr,
    required this.description,
    required this.icon,
    this.isClaimed = false,
    required this.descriptionAr,
  });

  DailyReward copyWith({bool? isClaimed}) {
    return DailyReward(
      day: day,
      points: points,
      title: title,
      titleAr: titleAr,
      description: description,
      icon: icon,
      isClaimed: isClaimed ?? this.isClaimed,
      descriptionAr: descriptionAr,
    );
  }
}

class DailyRewardProgress {
  final DateTime lastClaimDate;
  final int currentStreak;
  final int totalDaysClaimed;
  final List<int> claimedDays;

  const DailyRewardProgress({
    required this.lastClaimDate,
    required this.currentStreak,
    required this.totalDaysClaimed,
    required this.claimedDays,
  });

  factory DailyRewardProgress.initial() {
    return DailyRewardProgress(
      lastClaimDate: DateTime(2000),
      currentStreak: 0,
      totalDaysClaimed: 0,
      claimedDays: [],
    );
  }

  DailyRewardProgress copyWith({
    DateTime? lastClaimDate,
    int? currentStreak,
    int? totalDaysClaimed,
    List<int>? claimedDays,
  }) {
    return DailyRewardProgress(
      lastClaimDate: lastClaimDate ?? this.lastClaimDate,
      currentStreak: currentStreak ?? this.currentStreak,
      totalDaysClaimed: totalDaysClaimed ?? this.totalDaysClaimed,
      claimedDays: claimedDays ?? this.claimedDays,
    );
  }
}