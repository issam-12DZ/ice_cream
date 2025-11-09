import 'package:flutter/foundation.dart';
import '../services/audio_service.dart';

class AudioController with ChangeNotifier {
  final AudioService _audioService;
  bool _isRecording = false;
  String? _recordedFilePath;

  bool get isRecording => _isRecording;
  String? get recordedFilePath => _recordedFilePath;

  Future<void> startVoiceRecording() async {
    try {
      // Vérifier les permissions
      if (!await _checkPermissions()) return;

      _isRecording = true;
      notifyListeners();

      // Démarrer l'enregistrement (exemple avec un package d'enregistrement)
      // await _recorder.startRecording(toFile: 'enregistrement_${DateTime.now().millisecondsSinceEpoch}.aac');

      print("🎤 Enregistrement démarré...");

    } catch (e) {
      print("Erreur d'enregistrement: $e");
      _isRecording = false;
      notifyListeners();
    }
  }

  Future<void> stopVoiceRecording() async {
    try {
      // Arrêter l'enregistrement
      // final path = await _recorder.stopRecording();

      _isRecording = false;
      // _recordedFilePath = path;
      notifyListeners();

      print("✅ Enregistrement sauvegardé");

    } catch (e) {
      print("Erreur arrêt enregistrement: $e");
      _isRecording = false;
      notifyListeners();
    }
  }

  Future<bool> _checkPermissions() async {
    // Vérifier et demander les permissions microphone
    // var status = await Permission.microphone.request();
    // return status.isGranted;
    return true; // Temporaire
  }

  AudioController(this._audioService) {
    _initializeAudio();
  }

  Future<void> _initializeAudio() async {
    await _audioService.initialize();
  }

  // Contrôles de musique
  Future<void> toggleMusic() async {
    if (_audioService.isMusicPlaying) {
      await _audioService.stopMusic();
    } else {
      await _audioService.playIceCreamSong();
    }
    notifyListeners();
  }

  Future<void> playSoundEffect(String effect) async {
    await _audioService.playSoundEffect(effect);
  }

  /*Future<void> startVoiceRecording() async {
    await _audioService.startRecording();
    notifyListeners();
  }*/

  // Contrôles de volume
  void setMusicVolume(double volume) {
    _audioService.setMusicVolume(volume);
    notifyListeners();
  }

  void setEffectsVolume(double volume) {
    _audioService.setEffectsVolume(volume);
    notifyListeners();
  }

  // Getters
  bool get isMusicPlaying => _audioService.isMusicPlaying;
  //bool get isRecording => _audioService.isRecording;
  double get musicVolume => _audioService.musicVolume;
  double get effectsVolume => _audioService.effectsVolume;
}