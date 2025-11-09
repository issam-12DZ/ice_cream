import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';
import 'package:ice_cream/controllers/audio_controller.dart';
import 'package:ice_cream/controllers/game_controller.dart';
import 'package:ice_cream/utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _dailyReminders = false;
  String _selectedLanguage = 'ar';

  @override
  Widget build(BuildContext context) {
    final audioController = context.watch<AudioController>();
    final gameController = context.read<GameController>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('الإعدادات'),
        backgroundColor: AppColors.primaryColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Section Audio
          _buildSectionHeader('الصوت'),
          _buildAudioSettings(audioController),
          const SizedBox(height: 20),

          // Section Notifications
          _buildSectionHeader('الإشعارات'),
          _buildNotificationSettings(),
          const SizedBox(height: 20),

          // Section Langue
          _buildSectionHeader('اللغة'),
          _buildLanguageSettings(),
          const SizedBox(height: 20),

          // Section Compte
          _buildSectionHeader('الحساب'),
          _buildAccountSettings(gameController),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.textColor,
        ),
      ),
    );
  }

  Widget _buildAudioSettings(AudioController audioController) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Musique
            Row(
              children: [
                const Icon(Icons.music_note, color: AppColors.primaryColor),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text('الموسيقى'),
                ),
                FlutterSwitch(
                  value: audioController.isMusicPlaying,
                  onToggle: (value) => audioController.toggleMusic(),
                  activeColor: AppColors.primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Volume musique
            Row(
              children: [
                const Icon(Icons.volume_up, color: AppColors.primaryColor),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text('صوت الموسيقى'),
                ),
                Slider(
                  value: audioController.musicVolume,
                  onChanged: (value) => audioController.setMusicVolume(value),
                  min: 0,
                  max: 1,
                  activeColor: AppColors.primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Volume effets
            Row(
              children: [
                const Icon(Icons.hearing, color: AppColors.primaryColor),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text('صوت المؤثرات'),
                ),
                Slider(
                  value: audioController.effectsVolume,
                  onChanged: (value) => audioController.setEffectsVolume(value),
                  min: 0,
                  max: 1,
                  activeColor: AppColors.primaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSettings() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.notifications, color: AppColors.primaryColor),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text('الإشعارات'),
                ),
                FlutterSwitch(
                  value: _notificationsEnabled,
                  onToggle: (value) => setState(() => _notificationsEnabled = value),
                  activeColor: AppColors.primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                const Icon(Icons.alarm, color: AppColors.primaryColor),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text('تذكير يومي'),
                ),
                FlutterSwitch(
                  value: _dailyReminders,
                  onToggle: (value) => setState(() => _dailyReminders = value),
                  activeColor: AppColors.primaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSettings() {
    final languages = [
      {'code': 'ar', 'name': 'العربية'},
      {'code': 'en', 'name': 'English'},
      {'code': 'fr', 'name': 'Français'},
    ];

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: languages.map((language) {
            return RadioListTile<String>(
              title: Text(language['name']!),
              value: language['code']!,
              groupValue: _selectedLanguage,
              onChanged: (value) {
                setState(() {
                  _selectedLanguage = value!;
                });
              },
              activeColor: AppColors.primaryColor,
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildAccountSettings(GameController gameController) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Réinitialiser la progression
            ListTile(
              leading: const Icon(Icons.restart_alt, color: Colors.red),
              title: const Text('إعادة تعيين التقدم'),
              subtitle: const Text('حذف جميع البيانات والبدء من جديد'),
              trailing: IconButton(
                icon: const Icon(Icons.info_outline),
                onPressed: () {
                  _showResetConfirmationDialog(gameController);
                },
              ),
            ),

            const Divider(),

            // À propos de l'application
            ListTile(
              leading: const Icon(Icons.info, color: AppColors.primaryColor),
              title: const Text('حول التطبيق'),
              subtitle: const Text('عالم آيس كريم السحري - الإصدار 1.0.0'),
              onTap: () {
                _showAboutDialog();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showResetConfirmationDialog(GameController gameController) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد إعادة التعيين'),
        content: const Text('هل أنت متأكد أنك تريد حذف جميع تقدمك؟ لا يمكن التراجع عن هذا الإجراء.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              gameController.resetProgress();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم إعادة تعيين التقدم بنجاح')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('حذف الكل'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حول التطبيق'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('عالم آيس كريم السحري'),
            SizedBox(height: 10),
            Text('تطبيق تعليمي ممتع يشجع الأطفال على تناول الفواكه الصحية من خلال صنع الآيس كريم الصحي.'),
            SizedBox(height: 10),
            Text('الإصدار: 1.0.0'),
            Text('التطوير: فريق نورة'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }
}