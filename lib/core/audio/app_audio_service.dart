import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'audio_keys.dart';

/// Centralized audio service for managing background music and sound effects.
/// Handles initialization, playback, pausing, and cleanup.
class AppAudioService {
  AppAudioService._();

  static final AppAudioService instance = AppAudioService._();

  final AudioPlayer _backgroundPlayer = AudioPlayer();
  bool _isInitialized = false;
  bool _isPlaying = false;

  /// Initialize the audio service.
  /// Should be called once when the app starts.
  Future<void> init() async {
    if (_isInitialized) return;

    try {
      // Set audio mode for background playback
      await _backgroundPlayer.setReleaseMode(ReleaseMode.loop);
      _isInitialized = true;
      debugPrint('AppAudioService: Initialized');
    } catch (e) {
      debugPrint('AppAudioService: Initialization error - $e');
    }
  }

  /// Play the onboarding background music loop.
  /// Automatically loops the audio.
  Future<void> playOnboardingLoop() async {
    if (!_isInitialized) {
      await init();
    }

    if (_isPlaying) {
      debugPrint('AppAudioService: Already playing, skipping');
      return;
    }

    try {
      await _backgroundPlayer.play(AssetSource(AudioKeys.onboardingBackground
          .replaceFirst('assets/', '')));
      _isPlaying = true;
      debugPrint('AppAudioService: Started onboarding loop');
    } catch (e) {
      debugPrint('AppAudioService: Play error - $e');
      _isPlaying = false;
    }
  }

  /// Pause the current audio playback.
  Future<void> pause() async {
    if (!_isInitialized || !_isPlaying) return;

    try {
      await _backgroundPlayer.pause();
      debugPrint('AppAudioService: Paused');
    } catch (e) {
      debugPrint('AppAudioService: Pause error - $e');
    }
  }

  /// Resume the paused audio playback.
  Future<void> resume() async {
    if (!_isInitialized) return;

    try {
      if (_isPlaying) {
        await _backgroundPlayer.resume();
        debugPrint('AppAudioService: Resumed');
      }
    } catch (e) {
      debugPrint('AppAudioService: Resume error - $e');
    }
  }

  /// Stop the current audio playback completely.
  Future<void> stop() async {
    if (!_isInitialized) return;

    try {
      await _backgroundPlayer.stop();
      _isPlaying = false;
      debugPrint('AppAudioService: Stopped');
    } catch (e) {
      debugPrint('AppAudioService: Stop error - $e');
    }
  }

  /// Dispose of the audio service and release resources.
  /// Should be called when the app is closing or audio is no longer needed.
  Future<void> dispose() async {
    try {
      await stop();
      await _backgroundPlayer.dispose();
      _isInitialized = false;
      debugPrint('AppAudioService: Disposed');
    } catch (e) {
      debugPrint('AppAudioService: Dispose error - $e');
    }
  }

  /// Check if audio is currently playing.
  bool get isPlaying => _isPlaying;
}
