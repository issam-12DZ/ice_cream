import 'package:ice_cream/models/fruit_model.dart';

class Recipe {
  final String id;
  final String name;
  final String nameAr;
  final List<Fruit> requiredFruits;
  final String instructions;
  final String imagePath;
  final int preparationTime; // en minutes
  final Difficulty difficulty;
  final List<String> healthBenefits; // Ajout de ce champ

  const Recipe({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.requiredFruits,
    required this.instructions,
    required this.imagePath,
    required this.preparationTime,
    required this.difficulty,
    required this.healthBenefits, // Ajout ici
  });

  // Ajoutez aussi la méthode copyWith si elle n'existe pas
  Recipe copyWith({
    String? id,
    String? name,
    String? nameAr,
    List<Fruit>? requiredFruits,
    String? instructions,
    String? imagePath,
    int? preparationTime,
    Difficulty? difficulty,
    List<String>? healthBenefits,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      requiredFruits: requiredFruits ?? this.requiredFruits,
      instructions: instructions ?? this.instructions,
      imagePath: imagePath ?? this.imagePath,
      preparationTime: preparationTime ?? this.preparationTime,
      difficulty: difficulty ?? this.difficulty,
      healthBenefits: healthBenefits ?? this.healthBenefits,
    );
  }
}
enum Difficulty {
  easy('سهل', 'assets/icons/easy.png'),
  medium('متوسط', 'assets/icons/medium.png'),
  hard('صعب', 'assets/icons/hard.png');

  const Difficulty(this.nameAr, this.iconPath);
  final String nameAr;
  final String iconPath;
}

class AppRecipes {
  static final List<Recipe> allRecipes = [
    Recipe(
      id: '1',
      name: 'Strawberry Ice Cream',
      nameAr: 'آيس كريم الفراولة',
      requiredFruits: [AppFruits.allFruits[0]],
      instructions: 'اخلطي الفراولة مع اللبن وقدميها مثلجة',
      imagePath: 'assets/images/ice_creams/strawberry_ice_cream.png',
      preparationTime: 10,
      difficulty: Difficulty.easy,
      healthBenefits: ['غني بفيتامين سي', 'مفيد للبشرة', 'يعزز المناعة'],
    ),
    Recipe(
      id: '2',
      name: 'Tropical Mix',
      nameAr: 'خليط استوائي',
      requiredFruits: [AppFruits.allFruits[1], AppFruits.allFruits[4]],
      instructions: 'امزجي المانغا والتوت معاً للحصول على نكهة استوائية',
      imagePath: 'assets/images/ice_creams/tropical_mix.png',
      preparationTime: 15,
      difficulty: Difficulty.medium,
      healthBenefits: ['مزيج من الفيتامينات', 'مضادات الأكسدة', 'طاقة طبيعية'],
    ),
    Recipe(
      id: '3',
      name: 'Apple Mint Delight',
      nameAr: 'تفاح ونعناع منعش',
      requiredFruits: [AppFruits.allFruits[2], AppFruits.allFruits[3]],
      instructions: '''
1. قشر التفاح وقطعه إلى مكعبات
2. أضف أوراق النعناع الطازج
3. اخلط مع اللبن الزبادي
4. جمد لمدة 4 ساعات
5. قدميها منعشة!
      ''',
      imagePath: 'assets/images/ice_creams/apple_mint_delight.png',
      preparationTime: 20,
      difficulty: Difficulty.easy,
      healthBenefits: ['مفيد للهضم', 'منعش', 'قليل السعرات'],
    ),
    Recipe(
      id: '4',
      name: 'Berry Blast',
      nameAr: 'انفجار التوت',
      requiredFruits: [AppFruits.allFruits[0], AppFruits.allFruits[4], AppFruits.allFruits[5]],
      instructions: '''
1. اغسل جميع التوت جيداً
2. اخلط الفراولة والتوت والمشمش
3. أضف العسل للتحلية
4. جمد مع القليل من الكريم
5. استمتع بالطعم المنعش!
      ''',
      imagePath: 'assets/images/ice_creams/berry_blast.png',
      preparationTime: 25,
      difficulty: Difficulty.medium,
      healthBenefits: ['مضادات أكسدة قوية', 'مفيد للذاكرة', 'غني بالألياف'],
    ),
    Recipe(
      id: '5',
      name: 'Mango Tango',
      nameAr: 'رقصة المانغو',
      requiredFruits: [AppFruits.allFruits[1], AppFruits.allFruits[5]],
      instructions: '''
1. اخلط المانغا الناضجة مع المشمش
2. أضف عصير البرتقال الطازج
3. اخفق حتى يصبح ناعماً
4. جمد في قوالب جميلة
5. زين بأوراق النعناع
      ''',
      imagePath: 'assets/images/ice_creams/mango_tango.png',
      preparationTime: 30,
      difficulty: Difficulty.hard,
      healthBenefits: ['غني بفيتامين أ', 'مفيد للبصر', 'يعزز النمو'],
    ),
    Recipe(
      id: '6',
      name: 'Fruit Rainbow',
      nameAr: 'قوس قزح الفواكه',
      requiredFruits: AppFruits.allFruits,
      instructions: '''
1. رتب الفواكه حسب الألوان
2. ابدأ بطبقة من الفراولة الحمراء
3. أضف طبقة المانغا الصفراء
4. ثم طبقة النعناع الخضراء
5. اختم بطبقة التوت الزرقاء
6. جمد وقدم كتحفة فنية!
      ''',
      imagePath: 'assets/images/ice_creams/fruit_rainbow.png',
      preparationTime: 40,
      difficulty: Difficulty.hard,
      healthBenefits: ['مزيج متكامل', 'جميع الفيتامينات', 'توازن غذائي'],
    ),
  ];
}