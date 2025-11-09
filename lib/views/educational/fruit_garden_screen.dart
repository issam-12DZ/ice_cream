import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ice_cream/controllers/game_controller.dart';
import 'package:ice_cream/controllers/audio_controller.dart';
import 'package:ice_cream/models/fruit_model.dart';
import 'package:ice_cream/utils/constants.dart';

class FruitGardenScreen extends StatefulWidget {
  const FruitGardenScreen({super.key});

  @override
  State<FruitGardenScreen> createState() => _FruitGardenScreenState();
}

class _FruitGardenScreenState extends State<FruitGardenScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final Map<String, bool> _fruitCollected = {};

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Initialiser l'état de collecte des fruits
    for (final fruit in AppFruits.allFruits) {
      _fruitCollected[fruit.id] = false;
    }
  }

  void _collectFruit(Fruit fruit) {
    setState(() {
      _fruitCollected[fruit.id] = true;
    });

    final gameController = context.read<GameController>();
    final audioController = context.read<AudioController>();

    // Collectionner le fruit dans la progression
    gameController.collectFruit(fruit.id);

    // Jouer un effet sonore
    audioController.playSoundEffect('fruit_collect.mp3');

    // Animation de rebond
    _animationController.forward(from: 0.0);
  }

  Widget _buildFruitCard(Fruit fruit) {
    final isCollected = _fruitCollected[fruit.id] ?? false;
    final gameController = context.watch<GameController>();
    final fruitCount = gameController.progress.fruitCollection[fruit.id] ?? 0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isCollected ? Colors.green.shade100 : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isCollected ? Colors.green : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: () => _collectFruit(fruit),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _animationController,
                child: Image.asset(
                  fruit.imagePath,
                  height: 80,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                fruit.nameAr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '×$fruitCount',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              if (isCollected) ...[
                const SizedBox(height: 5),
                const Icon(Icons.check_circle, color: Colors.green, size: 20),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameController = context.watch<GameController>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('حديقة الفواكه'),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          // En-tête avec statistiques
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.green, Colors.lightGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  'اجمع الفواكه الصحية!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem('الفواكه', '${gameController.progress.fruitCollection.length}'),
                    _buildStatItem('النقاط', '${gameController.progress.totalPoints}'),
                    _buildStatItem('المستوى', '${gameController.progress.level}'),
                  ],
                ),
              ],
            ),
          ),

          // Grille des fruits
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemCount: AppFruits.allFruits.length,
                itemBuilder: (context, index) {
                  final fruit = AppFruits.allFruits[index];
                  return _buildFruitCard(fruit);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}