import 'package:flutter/material.dart';
import 'package:ice_cream/models/challenge_model.dart';
import 'package:provider/provider.dart';
import 'package:ice_cream/controllers/audio_controller.dart';
import 'package:ice_cream/controllers/game_controller.dart';
import 'package:ice_cream/utils/constants.dart';
import 'package:ice_cream/services/animation_service.dart';
class SongInteractiveScreen extends StatefulWidget {
  const SongInteractiveScreen({super.key});

  @override
  State<SongInteractiveScreen> createState() => _SongInteractiveScreenState();
}

class _SongInteractiveScreenState extends State<SongInteractiveScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _currentLyricIndex = 0;
  bool _songCompleted = false;

  final List<Map<String, dynamic>> _lyrics = [
    {
      'text': 'آيس كريم.. آيس كريم..',
      'emoji': '🍦',
      'color': Colors.pink,
    },
    {
      'text': 'مع الفواكه صار سحري!',
      'emoji': '✨',
      'color': Colors.orange,
    },
    {
      'text': 'مانغا وفرولة وتفاحة',
      'emoji': '🥭🍓🍎',
      'color': Colors.green,
    },
    {
      'text': 'يا له من طعم رائع!',
      'emoji': '😋',
      'color': Colors.purple,
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  void _nextLyric() {
    if (_currentLyricIndex < _lyrics.length - 1) {
      setState(() {
        _currentLyricIndex++;
      });
      _animationController.forward(from: 0.0);
    } else {
      _completeSong();
    }
  }

  void _completeSong() {
    setState(() {
      _songCompleted = true;
    });

    final gameController = context.read<GameController>();
    final audioController = context.read<AudioController>();

    // Compléter le défi de la chanson
    gameController.completeChallenge('3');
    audioController.playSoundEffect('success.mp3');
  }

  void _recordVoice() {
    final audioController = context.read<AudioController>();

    if (audioController.isRecording) {
      // Arrêter l'enregistrement
      audioController.stopVoiceRecording();

      // Afficher un message de succès
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Enregistrement sauvegardé!'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      // Démarrer l'enregistrement
      audioController.startVoiceRecording();

      // Afficher un message d'enregistrement
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🎤 Enregistrement en cours...'),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final audioController = context.watch<AudioController>();
    final currentLyric = _lyrics[_currentLyricIndex];

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('أنشودة الآيس كريم'),
        backgroundColor: currentLyric['color'],
        actions: [
          IconButton(
            icon: Icon(
              audioController.isMusicPlaying ? Icons.music_off : Icons.music_note,
            ),
            onPressed: () => audioController.toggleMusic(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Affichage de la parole actuelle
            Expanded(
              child: Center(
                child: ScaleTransition(
                  scale: _animationController,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        currentLyric['emoji'],
                        style: const TextStyle(fontSize: 80),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        decoration: BoxDecoration(
                          color: currentLyric['color'].withOpacity(0.2),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: currentLyric['color'], width: 2),
                        ),
                        child: Text(
                          currentLyric['text'],
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: currentLyric['color'],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Boutons d'interaction
            if (!_songCompleted) ...[
              ElevatedButton(
                onPressed: _nextLyric,
                style: ElevatedButton.styleFrom(
                  backgroundColor: currentLyric['color'],
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                child: const Text(
                  'التالي',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: _recordVoice,
                style: ElevatedButton.styleFrom(
                  backgroundColor: audioController.isRecording ? Colors.red : Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(audioController.isRecording ? Icons.stop : Icons.mic),
                    const SizedBox(width: 8),
                    Text(audioController.isRecording ? 'إيقاف التسجيل' : 'سجّل صوتك'),
                  ],
                ),
              ),
            ],

            // Message de félicitations
            if (_songCompleted) ...[
              AnimationService().confettiAnimation,
              const SizedBox(height: 20),
              const Text(
                'أحسنت! لقد أكملت الأنشودة 🎉',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                '+${AppChallenges.initialChallenges.firstWhere((c) => c.id == '3').rewardPoints} نقطة',
                style: const TextStyle(fontSize: 18, color: Colors.green),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}