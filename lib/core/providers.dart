import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/shared_preferences_service.dart';
import '../models/studio_settings.dart';
import '../models/podcast_project.dart';

// Provider for SharedPreferences instance
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(); // Initialized in main.dart
});

// Provider for SharedPreferencesService
final sharedPreferencesServiceProvider = Provider<SharedPreferencesService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SharedPreferencesService(prefs);
});

// Settings Notifier
class SettingsNotifier extends Notifier<StudioSettings> {
  late SharedPreferencesService _prefsService;

  @override
  StudioSettings build() {
    _prefsService = ref.watch(sharedPreferencesServiceProvider);
    return _prefsService.loadSettings();
  }

  void updateAppearanceMode(String mode) {
    state = state.copyWith(appearanceMode: mode);
    _prefsService.saveSettings(state);
  }

  void updateAnimationLevel(String level) {
    state = state.copyWith(animationLevel: level);
    _prefsService.saveSettings(state);
  }

  void toggleHaptics(bool enabled) {
    state = state.copyWith(hapticsEnabled: enabled);
    _prefsService.saveSettings(state);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, StudioSettings>(() {
  return SettingsNotifier();
});

// History Notifier
class HistoryNotifier extends Notifier<List<PodcastProject>> {
  late SharedPreferencesService _prefsService;

  @override
  List<PodcastProject> build() {
    _prefsService = ref.watch(sharedPreferencesServiceProvider);
    return _prefsService.loadHistory();
  }

  void addProject(PodcastProject project) {
    _prefsService.addProjectToHistory(project);
    state = _prefsService.loadHistory();
  }

  void removeProject(String id) {
    _prefsService.removeProjectFromHistory(id);
    state = _prefsService.loadHistory();
  }

  void reload() {
    state = _prefsService.loadHistory();
  }
}

final historyProvider = NotifierProvider<HistoryNotifier, List<PodcastProject>>(() {
  return HistoryNotifier();
});

// Last Project Provider
class LastProjectNotifier extends Notifier<PodcastProject?> {
  @override
  PodcastProject? build() {
    return ref.watch(sharedPreferencesServiceProvider).loadLastProject();
  }

  void updateLastProject(PodcastProject project) {
    ref.read(sharedPreferencesServiceProvider).saveLastProject(project);
    state = project;
  }
}

final lastProjectProvider = NotifierProvider<LastProjectNotifier, PodcastProject?>(() {
  return LastProjectNotifier();
});
