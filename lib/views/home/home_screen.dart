import 'package:flutter/material.dart';
import 'package:ice_cream/models/character_model.dart';
import 'package:ice_cream/models/fruit_model.dart';
import 'package:ice_cream/utils/constants.dart';
import 'package:ice_cream/views/educational/challenges_screen.dart';
import 'package:ice_cream/views/educational/fruit_garden_screen.dart';
import 'package:ice_cream/views/educational/ice_cream_factory_screen.dart';
import 'package:ice_cream/views/educational/song_interactive_screen.dart';
import 'package:ice_cream/views/profiles/profile_screen.dart';
import 'package:ice_cream/views/rewards/daily_rewards_screen.dart';
import 'package:ice_cream/views/games/fruit_memory_game.dart';
import 'package:ice_cream/views/games/fruit_sorting_game.dart';
import 'package:ice_cream/views/education/nutrition_facts_list_screen.dart';
import 'package:ice_cream/views/games/arabic_alphabet_game.dart';
import 'package:ice_cream/views/games/letter_memory_game.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MainMenuScreen(),
    const FruitGardenScreen(),
    const IceCreamFactoryScreen(),
    const ChallengesScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: _screens[_currentIndex],
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) => setState(() => _currentIndex = index),
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.textColor.withOpacity(0.6),
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'الرئيسية',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.nature),
          label: 'الحديقة',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.icecream),
          label: 'المصنع',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.emoji_events),
          label: 'التحديات',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'الملف',
        ),
      ],
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // En-tête avec le personnage
            _buildHeaderSection(),

            const SizedBox(height: 30),

            // Grille des activités
            _buildActivitiesGrid(context),

            const SizedBox(height: 20),

            // Section des fruits préférés
            _buildFavoriteFruitsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/backgrounds/welcome_bg.png'),
          fit: BoxFit.cover,
        ),
        gradient: LinearGradient(
          colors: [
            AppColors.primaryColor,
            AppColors.secondaryColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Personnage Noura
          Image.asset(
            NouraCharacter.character.imagePath,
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

          // Message de bienvenue
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Column(
              children: [
                Text(
                  'مرحباً بك في عالم الآيس كريم السحري!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text(
                  'لنصنع معاً آيس كريم صحي ولذيذ!',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivitiesGrid(BuildContext context) {
    final List<Map<String, dynamic>> activities = [
      {
        'icon': Icons.music_note,
        'title': 'أنشودة الآيس كريم',
        'color': Colors.pink,
        'screen': const SongInteractiveScreen(),
      },
      {
        'icon': Icons.nature_people,
        'title': 'حديقة الفواكه',
        'color': Colors.green,
        'screen': const FruitGardenScreen(),
      },
      {
        'icon': Icons.architecture,
        'title': 'مصنع الآيس كريم',
        'color': Colors.orange,
        'screen': const IceCreamFactoryScreen(),
      },
      {
        'icon': Icons.emoji_events,
        'title': 'التحديات',
        'color': Colors.purple,
        'screen': const ChallengesScreen(),
      },
      // Nouvelles activités
      {
        'icon': Icons.card_giftcard,
        'title': 'المكافآت اليومية',
        'color': Colors.amber,
        'screen': const DailyRewardsScreen(),
      },
      {
        'icon': Icons.memory,
        'title': 'لعبة الذاكرة',
        'color': Colors.blue,
        'screen': const FruitMemoryGame(),
      },
      {
        'icon': Icons.sort,
        'title': 'ترتيب الفواكه',
        'color': Colors.teal,
        'screen': const FruitSortingGame(),
      },
      {
        'icon': Icons.abc,
        'title': 'الحروف العربية',
        'color': Colors.indigo,
        'screen': const ArabicAlphabetGame(), // Ajoutez cette ligne
      },
      {
        'icon': Icons.abc,
        'title': 'لعبة الذاكرة - الحروف',
        'color': Colors.indigo,
        'screen': const LetterMemoryGame(), // Ajoutez cette ligne
      },
      {
        'icon': Icons.nature,
        'title': 'معلومات غذائية',
        'color': Colors.lightGreen,
        'screen': const NutritionFactsListScreen(), // Nouvel écran liste
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 1.2,
        ),
        itemCount: activities.length,
        itemBuilder: (context, index) {
          final activity = activities[index];
          return _buildActivityCard(context, activity);
        },
      ),
    );
  }
  Widget _buildActivityCard(BuildContext context,
      Map<String, dynamic> activity) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => activity['screen']),
          );
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                (activity['color'] as Color).withOpacity(0.8),
                (activity['color'] as Color).withOpacity(0.4),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                activity['icon'] as IconData,
                size: 40,
                color: Colors.white,
              ),
              const SizedBox(height: 10),
              Text(
                activity['title'] as String,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteFruitsSection() {
    final List<Fruit> favoriteFruits = NouraCharacter.character.favoriteFruits;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'فواكه نورة المفضلة',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textColor,
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: favoriteFruits.length,
              itemBuilder: (context, index) {
                final fruit = favoriteFruits[index];
                return _buildFavoriteFruitCard(fruit);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteFruitCard(Fruit fruit) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            fruit.imagePath,
            height: 60,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.eco, color: Colors.green),
              );
            },
          ),
          const SizedBox(height: 8),
          Text(
            fruit.nameAr,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}