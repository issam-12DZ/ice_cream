import 'package:ice_cream/models/fruit_model.dart';

class IceCream {
  final String id;
  final String name;
  final String nameAr;
  final List<Fruit> ingredients;
  final String imagePath;
  final int healthScore;
  final String description;
  final bool isUnlocked;

  const IceCream({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.ingredients,
    required this.imagePath,
    required this.healthScore,
    required this.description,
    this.isUnlocked = false,
  });

  // Calculer le score de santé basé sur les ingrédients
  int calculateHealthScore() {
    return ingredients.length * 20; // Score simplifié
  }

  IceCream copyWith({
    String? id,
    String? name,
    String? nameAr,
    List<Fruit>? ingredients,
    String? imagePath,
    int? healthScore,
    String? description,
    bool? isUnlocked,
  }) {
    return IceCream(
      id: id ?? this.id,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      ingredients: ingredients ?? this.ingredients,
      imagePath: imagePath ?? this.imagePath,
      healthScore: healthScore ?? this.healthScore,
      description: description ?? this.description,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }
}