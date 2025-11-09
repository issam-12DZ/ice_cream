// views/games/letter_memory_game.dart
import 'package:flutter/material.dart';
import 'package:ice_cream/models/arabic_letter_model.dart';

class LetterMemoryGame extends StatefulWidget {
  const LetterMemoryGame({super.key});

  @override
  State<LetterMemoryGame> createState() => _LetterMemoryGameState();
}

class _LetterMemoryGameState extends State<LetterMemoryGame> {
  late List<MemoryLetter> _letters;
  MemoryLetter? _selectedLetter;
  int _foundPairs = 0;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    // Prendre 6 lettres pour créer des paires
    final selectedLetters = ArabicAlphabet.letters.take(6).toList();
    _letters = [];

    for (final letter in selectedLetters) {
      _letters.add(MemoryLetter(letter: letter, id: '${letter.letter}_1'));
      _letters.add(MemoryLetter(letter: letter, id: '${letter.letter}_2'));
    }

    _letters.shuffle();
    _foundPairs = 0;
    setState(() {});
  }

  void _onLetterTap(MemoryLetter tappedLetter) {
    if (tappedLetter.isFlipped || tappedLetter.isMatched) return;

    setState(() {
      tappedLetter.isFlipped = true;
    });

    if (_selectedLetter == null) {
      _selectedLetter = tappedLetter;
    } else {
      // Vérifier si c'est une paire
      if (_selectedLetter!.letter.letter == tappedLetter.letter.letter) {
        _selectedLetter!.isMatched = true;
        tappedLetter.isMatched = true;
        _foundPairs++;
        _selectedLetter = null;

        if (_foundPairs == 6) {
          _showSuccessDialog();
        }
      } else {
        Future.delayed(const Duration(milliseconds: 1000), () {
          setState(() {
            _selectedLetter!.isFlipped = false;
            tappedLetter.isFlipped = false;
            _selectedLetter = null;
          });
        });
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 أحسنت!'),
        content: const Text('لقد وجدت جميع أزواج الحروف!'),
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
      appBar: AppBar(
        title: const Text('لعبة الذاكرة - الحروف'),
        backgroundColor: Colors.purple,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: _letters.length,
        itemBuilder: (context, index) {
          final letter = _letters[index];
          return _buildLetterCard(letter);
        },
      ),
    );
  }

  Widget _buildLetterCard(MemoryLetter memoryLetter) {
    return GestureDetector(
      onTap: () => _onLetterTap(memoryLetter),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: memoryLetter.isFlipped || memoryLetter.isMatched
              ? memoryLetter.letter.color
              : Colors.blue,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: memoryLetter.isMatched ? Colors.green : Colors.grey,
          ),
        ),
        child: Center(
          child: memoryLetter.isFlipped || memoryLetter.isMatched
              ? Text(
            memoryLetter.letter.letter,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          )
              : const Icon(Icons.question_mark, color: Colors.white),
        ),
      ),
    );
  }
}

class MemoryLetter {
  final ArabicLetter letter;
  final String id;
  bool isFlipped;
  bool isMatched;

  MemoryLetter({
    required this.letter,
    required this.id,
    this.isFlipped = false,
    this.isMatched = false,
  });
}