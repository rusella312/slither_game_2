import 'package:flame_audio/flame_audio.dart';

/// Servicio centralizado para manejar la música de fondo.
///
/// Usa la carpeta por defecto de Flame:
///   assets/audio/menu_music.mp3
///   assets/audio/game_music.mp3
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  bool _initialized = false;
  String? _currentTrack;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await FlameAudio.bgm.initialize();
    _initialized = true;
  }

  /// Reproduce la música del menú (inicio, lobby, etc).
  Future<void> playMenuMusic() async {
    await _playLoop('menu_music.mp3');
  }

  /// Reproduce la música del juego.
  Future<void> playGameMusic() async {
    await _playLoop('game_music.mp3');
  }

  /// Detiene cualquier música en reproducción.
  Future<void> stop() async {
    if (!_initialized) return;
    await FlameAudio.bgm.stop();
    _currentTrack = null;
  }

  Future<void> _playLoop(String fileName, {double volume = 0.5}) async {
    await _ensureInitialized();

    // Si ya está sonando esta misma pista, no reiniciamos.
    if (_currentTrack == fileName && FlameAudio.bgm.isPlaying) {
      return;
    }

    await FlameAudio.bgm.stop();
    _currentTrack = fileName;
    await FlameAudio.bgm.play(fileName, volume: volume);
  }
}


