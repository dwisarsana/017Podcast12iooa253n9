import 'package:shared_preferences/shared_preferences.dart';
import '../models/podcast_project.dart';
import '../models/studio_settings.dart';

class SharedPreferencesService {
  static const String _keyHistory = 'podcast_history';
  static const String _keyLastProject = 'podcast_last_project';
  static const String _keySettings = 'podcast_settings';
  static const String _keyAppearanceMode = 'appearance_mode';
  static const String _keyAnimationMode = 'animation_mode';

  final SharedPreferences _prefs;

  SharedPreferencesService(this._prefs);

  Future<void> saveSettings(StudioSettings settings) async {
    await _prefs.setString(_keySettings, settings.toJson());
    await _prefs.setString(_keyAppearanceMode, settings.appearanceMode);
    await _prefs.setString(_keyAnimationMode, settings.animationLevel);
  }

  StudioSettings loadSettings() {
    final settingsJson = _prefs.getString(_keySettings);
    if (settingsJson != null) {
      return StudioSettings.fromJson(settingsJson);
    }
    return StudioSettings();
  }

  Future<void> saveLastProject(PodcastProject project) async {
    await _prefs.setString(_keyLastProject, project.toJson());
  }

  PodcastProject? loadLastProject() {
    final projectJson = _prefs.getString(_keyLastProject);
    if (projectJson != null) {
      return PodcastProject.fromJson(projectJson);
    }
    return null;
  }

  Future<void> saveHistory(List<PodcastProject> projects) async {
    final jsonList = projects.map((p) => p.toJson()).toList();
    await _prefs.setStringList(_keyHistory, jsonList);
  }

  List<PodcastProject> loadHistory() {
    final jsonList = _prefs.getStringList(_keyHistory);
    if (jsonList != null) {
      return jsonList.map((jsonStr) => PodcastProject.fromJson(jsonStr)).toList();
    }
    return [];
  }

  Future<void> addProjectToHistory(PodcastProject project) async {
    final history = loadHistory();
    history.insert(0, project); // Add to beginning
    await saveHistory(history);
  }

  Future<void> removeProjectFromHistory(String id) async {
    final history = loadHistory();
    history.removeWhere((p) => p.id == id);
    await saveHistory(history);
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
