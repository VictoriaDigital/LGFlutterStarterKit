import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../entities/settings_entity.dart';

/// Service that manages persistent settings storage.
///
/// Uses SharedPreferences to persist LG connection settings
/// across app restarts.
class SettingsService {
  static const String _settingsKey = 'lg_settings';
  
  SharedPreferences? _prefs;

  /// Initializes the settings service.
  /// Must be called before using any other methods.
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Saves the given [settings] to persistent storage.
  Future<void> setSettings(SettingsEntity settings) async {
    if (_prefs == null) await init();
    await _prefs!.setString(_settingsKey, json.encode(settings.toMap()));
  }

  /// Retrieves the stored settings.
  /// Returns default settings if none are stored.
  SettingsEntity getSettings() {
    if (_prefs == null) {
      return SettingsEntity();
    }

    String? settingsJson = _prefs!.getString(_settingsKey);
    if (settingsJson != null) {
      return SettingsEntity.fromMap(json.decode(settingsJson));
    }
    return SettingsEntity();
  }

  /// Clears all stored settings.
  Future<void> clearSettings() async {
    if (_prefs == null) await init();
    await _prefs!.remove(_settingsKey);
  }

  /// Updates specific settings fields.
  Future<void> updateSettings({
    String? username,
    String? password,
    String? ip,
    int? port,
    int? screenAmount,
  }) async {
    final current = getSettings();
    final updated = current.copyWith(
      username: username,
      password: password,
      ip: ip,
      port: port,
      screenAmount: screenAmount,
    );
    await setSettings(updated);
  }
}
