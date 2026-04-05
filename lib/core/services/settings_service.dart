import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static final SettingsService _instance = SettingsService._internal();
  factory SettingsService() => _instance;
  SettingsService._internal();

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Volume
  double get alarmVolume => _prefs.getDouble('alarmVolume') ?? 0.8;
  Future<void> setAlarmVolume(double volume) async =>
      await _prefs.setDouble('alarmVolume', volume);

  // Snooze Length
  int get snoozeLengthMinutes => _prefs.getInt('snoozeLengthMinutes') ?? 5;
  Future<void> setSnoozeLength(int minutes) async =>
      await _prefs.setInt('snoozeLengthMinutes', minutes);

  // Challenge Difficulty
  String get challengeDifficulty =>
      _prefs.getString('challengeDifficulty') ?? 'Easy';
  Future<void> setChallengeDifficulty(String difficulty) async =>
      await _prefs.setString('challengeDifficulty', difficulty);

  // Silence After
  int get silenceAfterMinutes => _prefs.getInt('silenceAfterMinutes') ?? 10;
  Future<void> setSilenceAfter(int minutes) async =>
      await _prefs.setInt('silenceAfterMinutes', minutes);

  // Categories
  List<String> get selectedCategories =>
      _prefs.getStringList('selectedCategories') ?? ['Python'];
  Future<void> setSelectedCategories(List<String> categories) async =>
      await _prefs.setStringList('selectedCategories', categories);
}
