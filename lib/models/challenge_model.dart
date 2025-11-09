class Challenge {
  final String id;
  final String title;
  final String titleAr;
  final String description;
  final String descriptionAr;
  final ChallengeType type;
  final int target;
  final int currentProgress;
  final int rewardPoints;
  final bool isCompleted;
  final DateTime? completedDate;

  const Challenge({
    required this.id,
    required this.title,
    required this.titleAr,
    required this.description,
    required this.descriptionAr,
    required this.type,
    required this.target,
    this.currentProgress = 0,
    this.rewardPoints = 10,
    this.isCompleted = false,
    this.completedDate,
  });

  double get progressPercentage => target > 0 ? currentProgress / target : 0;

  Challenge copyWith({
    int? currentProgress,
    bool? isCompleted,
    DateTime? completedDate,
  }) {
    return Challenge(
      id: id,
      title: title,
      titleAr: titleAr,
      description: description,
      descriptionAr: descriptionAr,
      type: type,
      target: target,
      currentProgress: currentProgress ?? this.currentProgress,
      rewardPoints: rewardPoints,
      isCompleted: isCompleted ?? this.isCompleted,
      completedDate: completedDate ?? this.completedDate,
    );
  }
}

enum ChallengeType {
  eatFruit('أكل الفواكه', 'assets/icons/fruit_challenge.png'),
  makeIceCream('صنع الآيس كريم', 'assets/icons/ice_cream_challenge.png'),
  learnRecipe('تعلم وصفة', 'assets/icons/recipe_challenge.png'),
  completeSong('إنشودة الآيس كريم', 'assets/icons/song_challenge.png'),
  dailyStreak('التكرار اليومي', 'assets/icons/streak_challenge.png'); // Nouveau type

  const ChallengeType(this.nameAr, this.iconPath);
  final String nameAr;
  final String iconPath;
}

class AppChallenges {
  static final List<Challenge> initialChallenges = [
    Challenge(
      id: '1',
      title: 'Fruit Explorer',
      titleAr: 'مستكشف الفواكه',
      description: 'Try 3 different fruits',
      descriptionAr: 'جرب 3 أنواع مختلفة من الفواكه',
      type: ChallengeType.eatFruit,
      target: 3,
      rewardPoints: 20,
    ),
    Challenge(
      id: '2',
      title: 'First Ice Cream',
      titleAr: 'أول آيس كريم',
      description: 'Make your first healthy ice cream',
      descriptionAr: 'اصنع أول آيس كريم صحي',
      type: ChallengeType.makeIceCream,
      target: 1,
      rewardPoints: 30,
    ),
    Challenge(
      id: '3',
      title: 'Ice Cream Song',
      titleAr: 'أنشودة الآيس كريم',
      description: 'Complete the ice cream song',
      descriptionAr: 'أكمل أنشودة الآيس كريم',
      type: ChallengeType.completeSong,
      target: 1,
      rewardPoints: 25,
    ),

    // Nouveaux défis
    Challenge(
      id: '4',
      title: 'Fruit Collector',
      titleAr: 'جامع الفواكه',
      description: 'Collect 10 fruits in total',
      descriptionAr: 'اجمع 10 فواكه في المجموع',
      type: ChallengeType.eatFruit,
      target: 10,
      rewardPoints: 40,
    ),
    Challenge(
      id: '5',
      title: 'Master Chef',
      titleAr: 'الشيف الماهر',
      description: 'Create 5 different ice creams',
      descriptionAr: 'اصنع 5 أنواع مختلفة من الآيس كريم',
      type: ChallengeType.makeIceCream,
      target: 5,
      rewardPoints: 60,
    ),
    Challenge(
      id: '6',
      title: 'Healthy Eater',
      titleAr: 'الآكل الصحي',
      description: 'Eat fruits for 3 consecutive days',
      descriptionAr: 'تناول الفواكه لمدة 3 أيام متتالية',
      type: ChallengeType.dailyStreak,
      target: 3,
      rewardPoints: 50,
    ),
    Challenge(
      id: '7',
      title: 'Fruit Mixer',
      titleAr: 'خالط الفواكه',
      description: 'Mix 3 different fruits in one ice cream',
      descriptionAr: 'امزج 3 فواكه مختلفة في آيس كريم واحد',
      type: ChallengeType.makeIceCream,
      target: 1,
      rewardPoints: 35,
    ),
  ];

}
