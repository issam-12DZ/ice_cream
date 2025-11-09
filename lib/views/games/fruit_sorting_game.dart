import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/game_controller.dart';
import '../../models/fruit_model.dart';
import '../../utils/constants.dart';

class FruitSortingGame extends StatefulWidget {
  const FruitSortingGame({super.key});

  @override
  State<FruitSortingGame> createState() => _FruitSortingGameState();
}

class _FruitSortingGameState extends State<FruitSortingGame> {
  late List<Fruit> _fruitsToSort;
  List<Fruit> _sortedFruits = [];
  int _currentLevel = 1;
  int _score = 0;
  bool _gameCompleted = false;

  final Map<int, String> _sortingCriteria = {
    1: 'الحجم',      // Taille - jamais utilisé
    2: 'الألوان',    // Couleurs - jamais utilisé
    3: 'الفصول',     // Saisons - jamais utilisé
    4: 'الفيتامينات', // Vitamines - jamais utilisé
  };

  @override
  void initState() {
    super.initState();
    _startLevel(_currentLevel);
  }

  void _startLevel(int level) {
    // Sélectionner des fruits spécifiques pour chaque niveau
    _fruitsToSort = _getFruitsForLevel(level);
    _sortedFruits = [];
    _gameCompleted = false;

    // Mélanger les fruits
    _fruitsToSort.shuffle();
    setState(() {});
  }

// Ajouter cette méthode pour sélectionner les fruits appropriés
  List<Fruit> _getFruitsForLevel(int level) {
    switch (level) {
      case 1: // Niveau taille - choisir des fruits avec différentes tailles
        return [
          AppFruits.allFruits[3], // Menthe (0.8)
          AppFruits.allFruits[4], // Myrtille (1.0)
          AppFruits.allFruits[0], // Fraise (1.5)
          AppFruits.allFruits[5], // Abricot (2.0)
        ];
      case 2: // Niveau couleur - choisir des fruits avec couleurs distinctes
        return [
          AppFruits.allFruits[0], // Fraise (Rouge)
          AppFruits.allFruits[1], // Mangue (Orange)
          AppFruits.allFruits[4], // Myrtille (Bleu)
          AppFruits.allFruits[3], // Menthe (Vert)
        ];
      case 3: // Niveau saison - choisir des fruits de saisons différentes
        return [
          AppFruits.allFruits[0], // Fraise (Printemps)
          AppFruits.allFruits[1], // Mangue (Été)
          AppFruits.allFruits[2], // Pomme (Automne)
          AppFruits.allFruits[3], // Menthe (Toutes saisons)
        ];
      case 4: // Niveau vitamines - choisir des fruits avec vitamines différentes
        return [
          AppFruits.allFruits[0], // Fraise (C)
          AppFruits.allFruits[1], // Mangue (A)
          AppFruits.allFruits[2], // Pomme (B)
          AppFruits.allFruits[3], // Menthe (K)
        ];
      default:
        return AppFruits.allFruits.take(4).toList();
    }
  }
  bool _isSortedCorrectly() {
    if (_sortedFruits.length != 4) return false;

    switch (_currentLevel) {
      case 1: // ✅ Trier par taille (petit → grand)
        for (int i = 0; i < _sortedFruits.length - 1; i++) {
          if (_sortedFruits[i].size > _sortedFruits[i + 1].size) {
            return false;
          }
        }
        return true;

      case 2: // ✅ Trier par couleur (ordre spécifique des couleurs)
        final colorOrder = ['#FF6B6B', '#FFA726', '#5C6BC0', '#66BB6A']; // Rouge, Orange, Bleu, Vert
        for (int i = 0; i < _sortedFruits.length; i++) {
          if (_sortedFruits[i].color != colorOrder[i]) {
            return false;
          }
        }
        return true;

      case 3: // ✅ Trier par saison (ordre des saisons)
        final seasonOrder = ['الربيع', 'الصيف', 'الخريف', 'مختلف الفصول'];
        for (int i = 0; i < _sortedFruits.length; i++) {
          if (_sortedFruits[i].season != seasonOrder[i]) {
            return false;
          }
        }
        return true;

      case 4: // ✅ Trier par vitamines (C, A, B, K)
        final vitaminOrder = ['C', 'A', 'B', 'K'];
        for (int i = 0; i < _sortedFruits.length; i++) {
          if (_sortedFruits[i].mainVitamin != vitaminOrder[i]) {
            return false;
          }
        }
        return true;

      default:
        return false;
    }
  }


  void _onFruitDropped(Fruit fruit, int position) {
    // Vérifier si la position est déjà occupée
    if (_sortedFruits.length > position) return;

    setState(() {
      _sortedFruits.add(fruit);
      _fruitsToSort.remove(fruit);
    });

    // Vérifier si le niveau est complété
    if (_fruitsToSort.isEmpty) {
      _checkLevelCompletion();
    }
  }
  void _checkLevelCompletion() {
    if (_sortedFruits.length == 4) {
      final isCorrect = _isSortedCorrectly();

      if (isCorrect) {
        _score += _currentLevel * 10;

        if (_currentLevel < 4) {
          _showLevelCompleteDialog();
        } else {
          _gameCompleted = true;
          _rewardPlayer();
        }
      } else {
        _showErrorFeedback();
      }
    }
  }

  void _showErrorFeedback() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('❌ الترتيب غير صحيح! حاول مرة أخرى'),
        backgroundColor: Colors.red,
      ),
    );

    // Réinitialiser après un délai
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _fruitsToSort.addAll(_sortedFruits);
        _sortedFruits.clear();
        _fruitsToSort.shuffle();
      });
    });
  }
  void _showLevelCompleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 مستوى مكتمل!'),
        content: Text('لقد أكملت المستوى $_currentLevel!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _currentLevel++;
              _startLevel(_currentLevel);
            },
            child: const Text('المستوى التالي'),
          ),
        ],
      ),
    );
  }

  void _rewardPlayer() {
    final gameController = context.read<GameController>();
    gameController.addPoints(_score);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎊 تهانينا!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('لقد أكملت جميع المستويات!'),
            Text('النقاط النهائية: $_score'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _currentLevel = 1;
              _score = 0;
              _startLevel(_currentLevel);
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
        title: const Text('لعبة ترتيب الفواكه'),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          // En-tête du jeu
          _buildGameHeader(),
          const SizedBox(height: 20),

          // Zone de tri
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Fruits à trier
                  Expanded(
                    child: _buildFruitsToSort(),
                  ),
                  const SizedBox(width: 20),

                  // Zone de dépôt
                  Expanded(
                    child: _buildSortingArea(),
                  ),
                ],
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
        child: Column(
          children: [
            Text(
              'المستوى $_currentLevel: ${_sortingCriteria[_currentLevel]}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              _getLevelInstructions(), // ✅ Instructions ajoutées
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('النقاط', '$_score'),
                _buildStatItem('المستوى', '$_currentLevel/4'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getLevelInstructions() {
    switch (_currentLevel) {
      case 1:
        return 'رتب الفواكه من الأصغر إلى الأكبر';
      case 2:
        return 'رتب الفواكه حسب ألوان قوس القزح (أحمر، برتقالي، أزرق، أخضر)';
      case 3:
        return 'رتب الفواكه حسب فصول السنة (ربيع، صيف، خريف، مختلف الفصول)';
      case 4:
        return 'رتب الفواكه حسب الفيتامينات (C, A, B, K)';
      default:
        return '';
    }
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

  Widget _buildFruitsToSort() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const Text(
            'اسحب الفواكه هنا',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _fruitsToSort.length,
              itemBuilder: (context, index) {
                final fruit = _fruitsToSort[index];
                return Draggable<Fruit>(
                  data: fruit, // ✅ Important: bien passer les données
                  feedback: Material(
                    elevation: 4,
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        fruit.imagePath,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  childWhenDragging: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Opacity(
                      opacity: 0.5,
                      child: Image.asset(
                        fruit.imagePath,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Image.asset(
                      fruit.imagePath,
                      fit: BoxFit.contain,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  void _resetFruit(int position) {
    if (position < _sortedFruits.length) {
      setState(() {
        final fruit = _sortedFruits[position];
        _sortedFruits.removeAt(position);
        _fruitsToSort.add(fruit);
      });
    }
  }
  Widget _buildSortingArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue),
      ),
      child: Column(
        children: [
          const Text(
            'الترتيب الصحيح',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                return DragTarget<Fruit>(
                  onWillAccept: (data) {
                    // ✅ Vérifier si on peut accepter le fruit
                    return _sortedFruits.length == index;
                  },
                  onAccept: (Fruit fruit) {
                    // ✅ Appeler la méthode quand le fruit est déposé
                    _onFruitDropped(fruit, index);
                  },
                  builder: (context, candidateData, rejectedData) {
                    if (index < _sortedFruits.length) {
                      final fruit = _sortedFruits[index];
                      return GestureDetector(
                        onTap: () => _resetFruit(index), // ✅ Permet de retirer un fruit mal placé
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green, width: 2),
                          ),
                          child: Stack(
                            children: [
                              Image.asset(
                                fruit.imagePath,
                                fit: BoxFit.contain,
                              ),
                              Positioned(
                                top: -5,
                                right: -5,
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    else {
                      return Container(
                        decoration: BoxDecoration(
                          color: candidateData.isNotEmpty
                              ? Colors.blue.shade100  // ✅ Feedback visuel pendant le drag
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: candidateData.isNotEmpty
                                ? Colors.blue
                                : Colors.grey,
                            width: candidateData.isNotEmpty ? 2 : 1,
                          ),
                        ),
                        child: Icon(
                          Icons.add,
                          color: candidateData.isNotEmpty ? Colors.blue : Colors.grey,
                          size: candidateData.isNotEmpty ? 30 : 24,
                        ),
                      );
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}