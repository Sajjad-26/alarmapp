import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'dart:async';
import '../widgets/alarm_tile.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:alarm/alarm.dart';
import 'package:alarm/utils/alarm_set.dart';
import 'settings_page.dart';
import 'package:alarm_hello_world/main.dart';
import 'challenge_page.dart';
import '../../../../core/services/settings_service.dart';

const platform = MethodChannel('com.zad.alarm_hello_world/permissions');

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<AlarmSettings> alarms = [];
  late StreamSubscription<AlarmSet> ringSubscription;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
    loadAlarms();

    // Check if an alarm is already ringing (e.g. app opened while ringing)
    _checkIsRinging();

    ringSubscription = Alarm.ringing.listen((alarmSet) {
      for (final alarm in alarmSet.alarms) {
        _navigateToChallenge(alarm);
      }
    });
  }

  Future<void> _checkPermissions() async {
    // Basic permissions
    await [Permission.notification].request();

    // Alarms permission (Mandatory for Android 13+)
    if (await Permission.scheduleExactAlarm.isDenied) {
      await Permission.scheduleExactAlarm.request();
    }

    // System Alert Window for lockscreen bypass on some devices
    if (await Permission.systemAlertWindow.isDenied) {
      await Permission.systemAlertWindow.request();
    }

    // Ignore battery optimizations to ensure alarms ring on time
    if (await Permission.ignoreBatteryOptimizations.isDenied) {
      await Permission.ignoreBatteryOptimizations.request();
    }

    // Android 14+ Full Screen Intent Permission
    try {
      debugPrint("Invoking canUseFullScreenIntent natively...");
      final bool canUseFullScreen = await platform.invokeMethod(
        'canUseFullScreenIntent',
      );
      debugPrint("canUseFullScreenIntent returned: $canUseFullScreen");
      if (!canUseFullScreen) {
        if (!mounted) return;
        _showFullScreenDialog();
      }
    } on PlatformException catch (e) {
      debugPrint("Failed to invoke canUseFullScreenIntent: '${e.message}'.");
    }
  }

  void _showFullScreenDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Action Required'),
        content: const Text(
          'On Android 14 and above, you must explicitly allow "Alarms & Reminders" (or "Full Screen Intent") in settings for the alarm challenge to appear over your lockscreen. Please enable this setting.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              platform.invokeMethod('requestFullScreenIntent');
            },
            child: const Text('OPEN SETTINGS'),
          ),
        ],
      ),
    );
  }

  void _checkIsRinging() async {
    final activeAlarms = await Alarm.getAlarms();
    for (final alarm in activeAlarms) {
      if (await Alarm.isRinging(alarm.id)) {
        _navigateToChallenge(alarm);
        break;
      }
    }
  }

  void _navigateToChallenge(AlarmSettings alarmSettings) {
    if (!mounted) return;

    // Use PostFrameCallback to ensure the navigator is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (context) => ChallengePage(alarmSettings: alarmSettings),
        ),
      );
    });
  }

  Future<void> _pickTimeAndSave([AlarmSettings? existingAlarm]) async {
    final initialTime = existingAlarm != null
        ? TimeOfDay.fromDateTime(existingAlarm.dateTime)
        : TimeOfDay.now();

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: initialTime,
      initialEntryMode: TimePickerEntryMode.dial,
    );

    if (selectedTime != null) {
      final now = DateTime.now();
      DateTime scheduleTime = DateTime(
        now.year,
        now.month,
        now.day,
        selectedTime.hour,
        selectedTime.minute,
      );

      if (scheduleTime.isBefore(now)) {
        scheduleTime = scheduleTime.add(const Duration(days: 1));
      }

      final volume = SettingsService().alarmVolume;
      final difficulty = SettingsService().challengeDifficulty;

      final alarmConfig = AlarmSettings(
        id: existingAlarm?.id ?? now.millisecondsSinceEpoch % 10000,
        dateTime: scheduleTime,
        assetAudioPath: 'assets/alarm.mp3',
        loopAudio: true,
        vibrate: true,
        androidFullScreenIntent: true,
        androidStopAlarmOnTermination: false,
        volumeSettings: VolumeSettings.fade(
          volume: volume,
          fadeDuration: const Duration(seconds: 3),
        ),
        notificationSettings: NotificationSettings(
          title: 'WAKE UP NEO',
          body: 'Solve the ($difficulty) challenge to dismiss.',
          stopButton: 'Dismiss',
          icon: 'notification_icon',
        ),
      );

      await Alarm.set(alarmSettings: alarmConfig);
      loadAlarms();
    }
  }

  @override
  void dispose() {
    ringSubscription.cancel();
    super.dispose();
  }

  Future<void> loadAlarms() async {
    final fetchedAlarms = await Alarm.getAlarms();
    if (!mounted) return;
    setState(() {
      alarms = fetchedAlarms;
      alarms.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1014),
      appBar: AppBar(
        title: const Text('ALARM'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: alarms.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.alarm_off,
                      size: 80,
                      color: Colors.white24,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No alarms set.',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(color: Colors.white54),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                itemCount: alarms.length,
                itemBuilder: (context, index) {
                  final alarm = alarms[index];
                  return Dismissible(
                    key: Key(alarm.id.toString()),
                    direction: DismissDirection.endToStart,
                    onDismissed: (direction) async {
                      await Alarm.stop(alarm.id);
                      loadAlarms();
                    },
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 32),
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: const Icon(
                        Icons.delete,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    child: AlarmTile(
                      alarm: alarm,
                      onTap: () => _pickTimeAndSave(alarm),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onPressed: () => _pickTimeAndSave(),
        backgroundColor: const Color(0xFF4A4458),
        child: const Icon(Icons.add, size: 36, color: Color(0xFFD0BCFF)),
      ),
    );
  }
}
