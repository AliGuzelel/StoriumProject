import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;
  AudioManager._internal();

  final AudioPlayer _player = AudioPlayer();

  Future<void> playStoryMusic(String assetPath) async {
    try {
      await _player.stop();
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.setVolume(0.5);
      await _player.play(AssetSource(assetPath.replaceFirst('assets/', '')));
    } catch (e) {
      // VERY IMPORTANT: swallow the error so UI never breaks
      print('Audio error: $e');
    }
  }

  Future<void> stopMusic() async {
    try {
      await _player.stop();
    } catch (_) {}
  }
}
