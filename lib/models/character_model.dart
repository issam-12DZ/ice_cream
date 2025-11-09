import 'package:ice_cream/models/fruit_model.dart';

class Character {
  final String name;
  final String nameAr;
  final String imagePath;
  final List<Fruit> favoriteFruits;
  final List<String> animations;
  final String description;

  const Character({
    required this.name,
    required this.nameAr,
    required this.imagePath,
    required this.favoriteFruits,
    required this.animations,
    required this.description,
  });
}

// Personnage principal Noura
class NouraCharacter {
  static Character get character => Character(
    name: 'Noura',
    nameAr: 'نورة',
    imagePath: 'assets/images/characters/noura.png', // Chemin réel
    favoriteFruits: [
      AppFruits.allFruits[0], // Fraise
      AppFruits.allFruits[1], // Mangue
      AppFruits.allFruits[2], // Pomme
    ],
    animations: [
      'assets/lottie/noura_idle.json', // Si vous avez des Lottie
      'assets/lottie/noura_happy.json',
    ],
    description: 'نورة طفلة تحب الفواكه والآيس كريم الصحي!',
  );
}