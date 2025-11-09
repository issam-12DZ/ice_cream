import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/game_controller.dart';
import '../../models/fruit_model.dart';
import '../../utils/constants.dart';

class FruitMemoryGame extends StatefulWidget {
  const FruitMemoryGame({super.key});

  @override
  State<FruitMemoryGame> createState() => _FruitMemoryGameState();
}

class _FruitMemoryGameState extends State<FruitMemoryGame> {
  late List<MemoryCard> _cards;
  MemoryCard? _firstCard;
  MemoryCard? _secondCard;
  bool _isProcessing = false;
  int _moves = 0;
  int _matches = 0;
  bool _gameCompleted = false;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    // Prendre 6 fruits pour créer 12 cartes (6 paires)
    final fruits = AppFruits.allFruits.take(6).toList();
    _cards = [];

    for (final fruit in fruits) {
      _cards.add(MemoryCard(fruit: fruit, id: '${fruit.id}_1'));
      _cards.add(MemoryCard(fruit: fruit, id: '${fruit.id}_2'));
    }

    _cards.shuffle();
    _moves = 0;
    _matches = 0;
    _gameCompleted = false;
    setState(() {});
  }

  void _onCardTap(MemoryCard card) {
    if (_isProcessing || card.isFlipped || card.isMatched) return;

    setState(() {
      card.isFlipped = true;
    });

    if (_firstCard == null) {
      _firstCard = card;
    } else {
      _secondCard = card;
      _moves++;
      _checkForMatch();
    }
  }

  void _checkForMatch() {
    _isProcessing = true;

    if (_firstCard!.fruit.id == _secondCard!.fruit.id) {
      // Match trouvé
      setState(() {
        _firstCard!.isMatched = true;
        _secondCard!.isMatched = true;
        _matches++;
      });

      if (_matches == 6) {
        _gameCompleted = true;
        _rewardPlayer();
      }
      _resetSelection();
    } else {
      // Pas de match, retourner les cartes après un délai
      Future.delayed(const Duration(milliseconds: 1000), () {
        setState(() {
          _firstCard!.isFlipped = false;
          _secondCard!.isFlipped = false;
          _resetSelection();
        });
      });
    }
  }

  void _resetSelection() {
    _firstCard = null;
    _secondCard = null;
    _isProcessing = false;
  }

  void _rewardPlayer() {
    final points = (50 - _moves).clamp(10, 30); // Plus de points pour moins de mouvements
    final gameController = context.read<GameController>();
    gameController.addPoints(points);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 أحسنت!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('لقد أكملت لعبة الذاكرة!'),
            Text('النقاط: $points'),
            Text('الحركات: $_moves'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _initializeGame();
            },
            child: const Text('العب مرة أخرى'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('لعبة الذاكرة'),
        backgroundColor: Colors.purple,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _initializeGame,
          ),
        ],
      ),
      body: Column(
        children: [
          // En-tête avec statistiques
          _buildGameHeader(),
          const SizedBox(height: 10),

          // Grille du jeu
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.8,
                ),
                itemCount: _cards.length,
                itemBuilder: (context, index) {
                  final card = _cards[index];
                  return _buildMemoryCard(card);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameHeader() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('الحركات', '$_moves'),
            _buildStatItem('التطابقات', '$_matches/6'),
            _buildStatItem('الحالة', _gameCompleted ? 'مكتمل' : 'جاري'),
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

  Widget _buildMemoryCard(MemoryCard card) {
    return GestureDetector(
      onTap: () => _onCardTap(card),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: card.isFlipped || card.isMatched ? Colors.white : Colors.blue,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: card.isMatched ? Colors.green : Colors.grey,
            width: card.isMatched ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: card.isFlipped || card.isMatched
            ? Image.asset(
          card.fruit.imagePath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Center(
              child: Text(
                card.fruit.nameAr,
                style: const TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            );
          },
        )
            : const Icon(Icons.question_mark, color: Colors.white, size: 30),
      ),
    );
  }
}

class MemoryCard {
  final Fruit fruit;
  final String id;
  bool isFlipped;
  bool isMatched;

  MemoryCard({
    required this.fruit,
    required this.id,
    this.isFlipped = false,
    this.isMatched = false,
  });
}