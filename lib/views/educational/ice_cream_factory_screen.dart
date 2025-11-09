import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ice_cream/controllers/game_controller.dart';
import 'package:ice_cream/controllers/audio_controller.dart';
import 'package:ice_cream/models/fruit_model.dart';
import 'package:ice_cream/models/ice_cream_model.dart';
import 'package:ice_cream/utils/constants.dart';

class IceCreamFactoryScreen extends StatefulWidget {
  const IceCreamFactoryScreen({super.key});

  @override
  State<IceCreamFactoryScreen> createState() => _IceCreamFactoryScreenState();
}

class _IceCreamFactoryScreenState extends State<IceCreamFactoryScreen> {
  final List<Fruit> _selectedFruits = [];
  IceCream? _createdIceCream;

  void _addFruit(Fruit fruit) {
    setState(() {
      _selectedFruits.add(fruit);
    });

    final audioController = context.read<AudioController>();
    audioController.playSoundEffect('click.mp3');
  }

  void _removeFruit(Fruit fruit) {
    setState(() {
      _selectedFruits.remove(fruit);
    });
  }

  void _createIceCream() {
    if (_selectedFruits.isNotEmpty) {
      final iceCream = IceCream(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: 'Custom Ice Cream',
        nameAr: 'آيس كريم مخصص',
        ingredients: List.from(_selectedFruits),
        imagePath: 'assets/images/ice_creams/custom_ice_cream.png',
        healthScore: _calculateHealthScore(),
        description: _generateDescription(),
      );

      setState(() {
        _createdIceCream = iceCream;
      });

      final gameController = context.read<GameController>();
      final audioController = context.read<AudioController>();

      // Débloquer l'ice cream et ajouter des points
      gameController.unlockIceCream(iceCream.id);
      audioController.playSoundEffect('success.mp3');

      // Vérifier le défi de création d'ice cream
      gameController.completeChallenge('2');
    }
  }

  int _calculateHealthScore() {
    return _selectedFruits.length * 20; // Score basé sur le nombre de fruits
  }

  String _generateDescription() {
    final fruitNames = _selectedFruits.map((f) => f.nameAr).join(' و ');
    return 'آيس كريم صحي مصنوع من $fruitNames';
  }

  void _resetFactory() {
    setState(() {
      _selectedFruits.clear();
      _createdIceCream = null;
    });
  }

  Widget _buildFruitSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'اختر الفواكه:',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: AppFruits.allFruits.length,
            itemBuilder: (context, index) {
              final fruit = AppFruits.allFruits[index];
              return _buildFruitOption(fruit);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFruitOption(Fruit fruit) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        children: [
          InkWell(
            onTap: () => _addFruit(fruit),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Image.asset(
                fruit.imagePath,
                height: 50,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            fruit.nameAr,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedFruits() {
    if (_selectedFruits.isEmpty) {
      return const Center(
        child: Text(
          'اختر بعض الفواكه لصنع الآيس كريم',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return Column(
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _selectedFruits.map((fruit) {
            return Chip(
              label: Text(fruit.nameAr),
              avatar: Image.asset(fruit.imagePath, width: 20, height: 20),
              onDeleted: () => _removeFruit(fruit),
              backgroundColor: Colors.green.shade50,
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _createIceCream,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          ),
          child: const Text(
            'اصنع الآيس كريم!',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildIceCreamResult() {
    if (_createdIceCream == null) return const SizedBox();

    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.amber, width: 2),
          ),
          child: Column(
            children: [
              const Icon(Icons.celebration, size: 40, color: Colors.amber),
              const SizedBox(height: 10),
              const Text(
                'آيس كريم جديد!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Image.asset(
                _createdIceCream!.imagePath,
                height: 100,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              Text(
                _createdIceCream!.description,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'نتيجة الصحية: ${_createdIceCream!.healthScore}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: _resetFactory,
                child: const Text('اصنع آخر'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('مصنع الآيس كريم'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFruitSelector(),
            const SizedBox(height: 30),
            Expanded(
              child: _buildSelectedFruits(),
            ),
            _buildIceCreamResult(),
          ],
        ),
      ),
    );
  }
}