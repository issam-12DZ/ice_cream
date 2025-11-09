// Créer un nouveau fichier : views/games/arabic_alphabet_game.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ice_cream/controllers/audio_controller.dart';
import 'package:ice_cream/controllers/game_controller.dart';
import 'package:ice_cream/models/arabic_letter_model.dart';
import 'package:ice_cream/utils/constants.dart';

class ArabicAlphabetGame extends StatefulWidget {
  const ArabicAlphabetGame({super.key});

  @override
  State<ArabicAlphabetGame> createState() => _ArabicAlphabetGameState();
}

class _ArabicAlphabetGameState extends State<ArabicAlphabetGame> {
  int _currentLetterIndex = 0;
  bool _showExample = false;
  bool _gameCompleted = false;

  ArabicLetter get _currentLetter => ArabicAlphabet.letters[_currentLetterIndex];

  void _nextLetter() {
    if (_currentLetterIndex < ArabicAlphabet.letters.length - 1) {
      setState(() {
        _currentLetterIndex++;
        _showExample = false;
      });
    } else {
      _completeGame();
    }
  }

  void _previousLetter() {
    if (_currentLetterIndex > 0) {
      setState(() {
        _currentLetterIndex--;
        _showExample = false;
      });
    }
  }

  void _toggleExample() {
    setState(() {
      _showExample = !_showExample;
    });
  }

  void _playLetterSound() {
    final audioController = context.read<AudioController>();
    audioController.playSoundEffect(_currentLetter.soundPath);
  }

  void _completeGame() {
    setState(() {
      _gameCompleted = true;
    });

    final gameController = context.read<GameController>();
    gameController.addPoints(25);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 أحسنت!'),
        content: const Text('لقد تعلمت جميع الحروف العربية!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentLetterIndex = 0;
                _gameCompleted = false;
                _showExample = false;
              });
            },
            child: const Text('ابدأ من جديد'),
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
        title: const Text('تعلم الحروف العربية'),
        backgroundColor: _currentLetter.color,
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: _playLetterSound,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Indicateur de progression
            _buildProgressIndicator(),
            const SizedBox(height: 20),

            // Carte de la lettre
            Expanded(
              child: _buildLetterCard(),
            ),

            // Contrôles
            if (!_gameCompleted) _buildControls(),

            // Message de félicitations
            if (_gameCompleted) _buildCompletionMessage(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Column(
      children: [
        LinearProgressIndicator(
          value: (_currentLetterIndex + 1) / ArabicAlphabet.letters.length,
          backgroundColor: Colors.grey[300],
          color: _currentLetter.color,
        ),
        const SizedBox(height: 8),
        Text(
          '${_currentLetterIndex + 1} / ${ArabicAlphabet.letters.length}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildLetterCard() {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _currentLetter.color.withOpacity(0.8),
              _currentLetter.color.withOpacity(0.4),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Lettre principale
              Text(
                _currentLetter.letter,
                style: const TextStyle(
                  fontSize: 120,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              // Nom et prononciation
              Text(
                '${_currentLetter.name} - ${_currentLetter.pronunciation}',
                style: const TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Exemple (si affiché)
              if (_showExample) ...[
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _currentLetter.exampleWord,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: _currentLetter.color,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(_currentLetter.exampleImage),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // Bouton précédent
        ElevatedButton(
          onPressed: _previousLetter,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Row(
            children: [
              Icon(Icons.arrow_back),
              SizedBox(width: 8),
              Text('السابق'),
            ],
          ),
        ),

        // Bouton exemple
        ElevatedButton(
          onPressed: _toggleExample,
          style: ElevatedButton.styleFrom(
            backgroundColor: _currentLetter.color,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: Row(
            children: [
              Icon(_showExample ? Icons.visibility_off : Icons.visibility),
              const SizedBox(width: 8),
              Text(_showExample ? 'إخفاء المثال' : 'عرض المثال'),
            ],
          ),
        ),

        // Bouton suivant
        ElevatedButton(
          onPressed: _nextLetter,
          style: ElevatedButton.styleFrom(
            backgroundColor: _currentLetter.color,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Row(
            children: [
              Text('التالي'),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionMessage() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.green),
      ),
      child: Column(
        children: [
          const Icon(Icons.celebration, size: 60, color: Colors.green),
          const SizedBox(height: 10),
          const Text(
            '🎉 مبروك!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'لقد تعلمت جميع الحروف العربية بنجاح!',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _currentLetterIndex = 0;
                _gameCompleted = false;
                _showExample = false;
              });
            },
            child: const Text('تعلم مرة أخرى'),
          ),
        ],
      ),
    );
  }
}