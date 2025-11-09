import 'package:flutter/material.dart';
import 'package:ice_cream/utils/constants.dart';
import 'package:ice_cream/views/home/home_screen.dart';
import 'package:ice_cream/services/animation_service.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  int _currentEmojiIndex = 0;
  bool _showIceCream = false;
  bool _showNoura = false;

  final List<String> _emojis = ['🍓', '🌿', '⚽', '🍑'];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );

    _startWelcomeSequence();
  }

  void _startWelcomeSequence() async {
    // Séquence d'animation des émojis
    for (int i = 0; i < _emojis.length; i++) {
      setState(() {
        _currentEmojiIndex = i;
      });
      await Future.delayed(const Duration(milliseconds: 800));
    }

    // Afficher l'image de l'ice cream
    setState(() {
      _showIceCream = true;
    });
    await Future.delayed(const Duration(milliseconds: 1000));

    // Afficher Noura
    setState(() {
      _showNoura = true;
    });

    // Démarrer les animations
    _animationController.forward();
  }

  void _navigateToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Arrière-plan animé
            _buildBackground(),

            // Contenu principal
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Émojis animés
                _buildEmojisSection(),

                const SizedBox(height: 40),

                // Image de l'ice cream
                if (_showIceCream) _buildIceCreamImage(),

                const SizedBox(height: 30),

                // Personnage Noura
                if (_showNoura) _buildNouraCharacter(),

                const SizedBox(height: 40),

                // Bouton Commencer
                if (_showNoura) _buildStartButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFF5F5),
            Color(0xFFFFEBEE),
            Color(0xFFFFCDD2),
          ],
        ),
      ),
      child: AnimatedOpacity(
        opacity: _showNoura ? 1.0 : 0.3,
        duration: const Duration(milliseconds: 1000),
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/backgrounds/welcome_bg.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmojisSection() {
    return Container(
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i <= _currentEmojiIndex; i++)
            if (i < _emojis.length)
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  _emojis[i],
                  style: TextStyle(
                    fontSize: i == _currentEmojiIndex ? 50 : 40,
                    shadows: [
                      Shadow(
                        blurRadius: 10,
                        color: Colors.black.withOpacity(0.2),
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }

  Widget _buildIceCreamImage() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Image.asset(
          'assets/images/ice_creams/welcome_ice_cream.png',
          height: 150,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 150,
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.icecream, size: 80, color: Colors.white),
            );
          },
        ),
      ),
    );
  }

  Widget _buildNouraCharacter() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          Image.asset(
            'assets/images/characters/noura.png',
            height: 120,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 120,
                decoration: const BoxDecoration(
                  color: Colors.pink,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, size: 60, color: Colors.white),
              );
            },
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Text(
              'مرحباً! أنا نورة، أحب الفواكه والآيس كريم الصحي!',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildStartButton() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: ElevatedButton(
        onPressed: _navigateToHome,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 8,
          shadowColor: AppColors.secondaryColor.withOpacity(0.5),
        ),
        child: const Text(
          'ابدأ الرحلة',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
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