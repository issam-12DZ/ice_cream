class Fruit {
  final String id;
  final String name;
  final String nameAr;
  final String imagePath;
  final String color;
  final List<String> healthBenefits;
  final bool isUnlocked;
  final Map<String, String> nutritionFacts;
  final String season;
  final String funFact;
  final double size; // Pour le niveau 1
  final String mainVitamin; // Pour le niveau 4

  const Fruit({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.imagePath,
    required this.color,
    required this.healthBenefits,
    this.isUnlocked = true,
    this.nutritionFacts = const {},
    this.season = 'مختلف الفصول',
    this.funFact = '',
    required this.size,
    required this.mainVitamin,
  });

  // Méthode pour créer une copie avec des valeurs modifiées
  Fruit copyWith({
    String? id,
    String? name,
    String? nameAr,
    String? imagePath,
    String? color,
    List<String>? healthBenefits,
    bool? isUnlocked,
    Map<String, String>? nutritionFacts,
    String? season,
    String? funFact,
  }) {
    return Fruit(
      id: id ?? this.id,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      imagePath: imagePath ?? this.imagePath,
      color: color ?? this.color,
      healthBenefits: healthBenefits ?? this.healthBenefits,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      nutritionFacts: nutritionFacts ?? this.nutritionFacts,
      season: season ?? this.season,
      funFact: funFact ?? this.funFact,
      size: size ?? this.size,
      mainVitamin: mainVitamin ?? this.mainVitamin,

    );
  }
}

class AppFruits {
  static final List<Fruit> allFruits = [
    Fruit(
      id: '1',
      name: 'Strawberry',
      nameAr: 'فراولة',
      imagePath: 'assets/images/fruits/strawberry.png',
      color: '#FF6B6B',
      healthBenefits: ['فيتامين سي', 'مضادات الأكسدة', 'صحة القلب'],
      nutritionFacts: {
        'السعرات': '32 سعرة',
        'فيتامين سي': '59 ملغ',
        'الألياف': '2 غرام',
        'السكر': '4.9 غرام',
        'الكالسيوم': '16 ملغ',
      },
      season: 'الربيع',
      funFact: 'الفراولة هي الفاكهة الوحيدة التي بذورها على القشرة الخارجية!',
      size: 1.5, // ✅ Ajouté - taille moyenne
      mainVitamin: 'C', // ✅ Ajouté
    ),
    Fruit(
      id: '2',
      name: 'Mango',
      nameAr: 'مانغا',
      imagePath: 'assets/images/fruits/mango.png',
      color: '#FFA726',
      healthBenefits: ['فيتامين أ', 'الهضم', 'المناعة'],
      nutritionFacts: {
        'السعرات': '60 سعرة',
        'فيتامين أ': '1082 وحدة',
        'فيتامين سي': '36 ملغ',
        'الألياف': '1.6 غرام',
        'البوتاسيوم': '168 ملغ',
      },
      season: 'الصيف',
      funFact: 'المانغا تسمى "ملكة الفواكه" وتنمو على الأشجار منذ 4000 سنة!',
      size: 3.0, // ✅ Ajouté - grande taille
      mainVitamin: 'A', // ✅ Ajouté
    ),
    Fruit(
      id: '3',
      name: 'Apple',
      nameAr: 'تفاحة',
      imagePath: 'assets/images/fruits/apple.png',
      color: '#EF5350',
      healthBenefits: ['الألياف', 'صحة الأسنان', 'الطاقة'],
      nutritionFacts: {
        'السعرات': '52 سعرة',
        'الألياف': '2.4 غرام',
        'فيتامين ك': '2.2 ميكروغرام',
        'البوتاسيوم': '107 ملغ',
        'الكربوهيدرات': '14 غرام',
      },
      season: 'الخريف',
      funFact: 'هناك أكثر من 7500 نوع مختلف من التفاح في العالم!',
      size: 2.5, // ✅ Ajouté - taille moyenne-grande
      mainVitamin: 'B', // ✅ Ajouté
    ),
    Fruit(
      id: '4',
      name: 'Mint',
      nameAr: 'نعناع',
      imagePath: 'assets/images/fruits/mint.png',
      color: '#66BB6A',
      healthBenefits: ['الهضم', 'الانتعاش', 'صحة الفم'],
      nutritionFacts: {
        'السعرات': '44 سعرة',
        'فيتامين أ': '4248 وحدة',
        'الحديد': '5.5 ملغ',
        'الكالسيوم': '199 ملغ',
        'المغنيسيوم': '63 ملغ',
      },
      season: 'مختلف الفصول',
      funFact: 'النعناع يمكن أن ينمو بسرعة كبيرة ويغطي الحديقة بأكملها!',
      size: 0.8, // ✅ Ajouté - petite taille
      mainVitamin: 'K', // ✅ Ajouté
    ),
    Fruit(
      id: '5',
      name: 'Blueberry',
      nameAr: 'توت',
      imagePath: 'assets/images/fruits/blueberry.png',
      color: '#5C6BC0',
      healthBenefits: ['الذاكرة', 'مضادات الأكسدة', 'صحة العين'],
      nutritionFacts: {
        'السعرات': '57 سعرة',
        'فيتامين ك': '19.3 ميكروغرام',
        'المنغنيز': '0.3 ملغ',
        'فيتامين سي': '9.7 ملغ',
        'الألياف': '2.4 غرام',
      },
      season: 'الصيف',
      funFact: 'التوت الأزرق واحد من الأطعمة القليلة التي تكون زرقاء اللون طبيعياً!',
      size: 1.0, // ✅ Ajouté - petite taille
      mainVitamin: 'C', // ✅ Ajouté
    ),
    Fruit(
      id: '6',
      name: 'Apricot',
      nameAr: 'مشمش',
      imagePath: 'assets/images/fruits/apricot.png',
      color: '#FFB74D',
      healthBenefits: ['فيتامين أ', 'البشرة', 'الهضم'],
      nutritionFacts: {
        'السعرات': '48 سعرة',
        'فيتامين أ': '1926 وحدة',
        'فيتامين سي': '10 ملغ',
        'البوتاسيوم': '259 ملغ',
        'الألياف': '2 غرام',
      },
      season: 'الصيف',
      funFact: 'المشمش المجفف كان طعاماً مفضلاً لدى المسافرين في الطريق القديم!',
      size: 2.0, // ✅ Ajouté - taille moyenne
      mainVitamin: 'A', // ✅ Ajouté
    ),
  ];
}