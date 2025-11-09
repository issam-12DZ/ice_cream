import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService with ChangeNotifier {
  final AudioPlayer _musicPlayer = AudioPlayer();
  final AudioPlayer _effectsPlayer = AudioPlayer();

  bool _isMusicPlaying = false;
  bool _isRecording = false;
  double _musicVolume = 1.0;
  double _effectsVolume = 1.0;

  bool get isMusicPlaying => _isMusicPlaying;
  bool get isRecording => _isRecording;
  double get musicVolume => _musicVolume;
  double get effectsVolume => _effectsVolume;

  Future<void> initialize() async {
    await _preloadSounds();
  }

  Future<void> _preloadSounds() async {
    try {
      // Test if audio files are accessible
      await _testAudioFile('audio/songs/ice_cream_song.mp3');
      await _testAudioFile('audio/sounds/click.mp3');
      if (kDebugMode) {
        print('Audio files preloaded successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error preloading audio: $e');
      }
    }
  }

  Future<void> _testAudioFile(String path) async {
    try {
      // Try to set source without playing to test file accessibility
      await _musicPlayer.setSource(AssetSource(path));
      await _musicPlayer.setSource(AssetSource(path)); // Reset to default state
    } catch (e) {
      if (kDebugMode) {
        print('Error testing audio file $path: $e');
      }
      rethrow;
    }
  }

  Future<void> playIceCreamSong() async {
    try {
      if (_isMusicPlaying) {
        await stopMusic();
        return;
      }

      await _musicPlayer.setVolume(_musicVolume);
      await _musicPlayer.play(AssetSource('audio/songs/ice_cream_song.mp3'));
      _isMusicPlaying = true;

      // Listen for completion
      _musicPlayer.onPlayerComplete.listen((_) {
        _isMusicPlaying = false;
        notifyListeners();
      });

      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error playing music: $e');
      }
      _isMusicPlaying = false;
      notifyListeners();
    }
  }

  Future<void> stopMusic() async {
    try {
      await _musicPlayer.stop();
      _isMusicPlaying = false;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error stopping music: $e');
      }
    }
  }

  Future<void> playSoundEffect(String effect) async {
    try {
      await _effectsPlayer.setVolume(_effectsVolume);
      await _effectsPlayer.play(AssetSource('audio/sounds/$effect'));
    } catch (e) {
      if (kDebugMode) {
        print('Error playing sound effect $effect: $e');
      }
    }
  }

  Future<void> startRecording() async {
    _isRecording = true;
    notifyListeners();
    // Implement recording logic
  }

  void setMusicVolume(double volume) {
    _musicVolume = volume;
    _musicPlayer.setVolume(volume);
    notifyListeners();
  }

  void setEffectsVolume(double volume) {
    _effectsVolume = volume;
    _effectsPlayer.setVolume(volume);
    notifyListeners();
  }

  @override
  void dispose() {
    _musicPlayer.dispose();
    _effectsPlayer.dispose();
    super.dispose();
  }
}