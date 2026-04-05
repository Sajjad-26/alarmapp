import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../../core/services/settings_service.dart';
import '../../../../core/theme/app_theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late double _volume;
  late String _difficulty;
  late int _snoozeMinutes;
  late List<String> _selectedCategories;

  final List<String> _allCategories = [
    'Python',
    'JavaScript',
    'Java',
    'Kotlin',
    'SQL',
    'C',
    'C++',
    'Rust',
    'Dart',
    'Flutter',
  ];

  @override
  void initState() {
    super.initState();
    _volume = SettingsService().alarmVolume;
    _difficulty = SettingsService().challengeDifficulty;
    _snoozeMinutes = SettingsService().snoozeLengthMinutes;
    _selectedCategories = List.from(SettingsService().selectedCategories);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'PREFERENCES',
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F1014), Color(0xFF1A1B23)],
              ),
            ),
          ),
          // Ambient Glows
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryColor.withValues(alpha: 0.15),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('ALARM CONFIG'),
                  const SizedBox(height: 16),
                  _buildGlassCard(
                    child: Column(
                      children: [
                        _buildSettingsRow(
                          icon: Icons.speed_rounded,
                          title: 'Difficulty',
                          value: _difficulty,
                          onTap: _toggleDifficulty,
                        ),
                        const Divider(color: Colors.white10),
                        _buildSettingsRow(
                          icon: Icons.snooze_rounded,
                          title: 'Snooze Length',
                          value: '$_snoozeMinutes min',
                          onTap: _cycleSnooze,
                        ),
                        const Divider(color: Colors.white10),
                        _buildVolumeSlider(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildSectionHeader('CODE CATEGORIES'),
                  const SizedBox(height: 16),
                  _buildGlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Select the languages you want to practice when the alarm rings:',
                          style: TextStyle(color: Colors.white60, fontSize: 13),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _allCategories.map((cat) {
                            final isSelected = _selectedCategories.contains(
                              cat,
                            );
                            return FilterChip(
                              label: Text(cat),
                              selected: isSelected,
                              selectedColor: AppTheme.primaryColor.withValues(
                                alpha: 0.3,
                              ),
                              checkmarkColor: AppTheme.primaryColor,
                              labelStyle: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white60,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                              backgroundColor: Colors.white.withValues(alpha: 0.05),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(
                                  color: isSelected
                                      ? AppTheme.primaryColor
                                      : Colors.white10,
                                ),
                              ),
                              onSelected: (bool value) {
                                setState(() {
                                  if (value) {
                                    _selectedCategories.add(cat);
                                  } else {
                                    if (_selectedCategories.length > 1) {
                                      _selectedCategories.remove(cat);
                                    }
                                  }
                                });
                                SettingsService().setSelectedCategories(
                                  _selectedCategories,
                                );
                              },
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Center(
                    child: Text(
                      'v1.0.8',
                      style: TextStyle(color: Colors.white24, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.primaryColor,
        fontWeight: FontWeight.bold,
        fontSize: 12,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildGlassCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05), width: 1),
      ),
      child: child,
    );
  }

  Widget _buildSettingsRow({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                color: AppTheme.secondaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildVolumeSlider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.volume_up_rounded,
                color: Colors.white70,
                size: 24,
              ),
              const SizedBox(width: 16),
              const Text(
                'Alarm Volume',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const Spacer(),
              Text(
                '${(_volume * 100).toInt()}%',
                style: const TextStyle(color: Colors.white38, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              thumbColor: AppTheme.secondaryColor,
              activeTrackColor: AppTheme.secondaryColor,
              inactiveTrackColor: Colors.white.withValues(alpha: 0.1),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
            ),
            child: Slider(
              value: _volume,
              onChanged: (val) {
                setState(() => _volume = val);
                SettingsService().setAlarmVolume(val);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _toggleDifficulty() {
    final List<String> options = ['Easy', 'Medium', 'Hard'];
    int currentIndex = options.indexOf(_difficulty);
    String nextDifficulty = options[(currentIndex + 1) % options.length];
    setState(() {
      _difficulty = nextDifficulty;
    });
    SettingsService().setChallengeDifficulty(nextDifficulty);
  }

  void _cycleSnooze() {
    final List<int> options = [5, 10, 15, 30];
    int currentIndex = options.indexOf(_snoozeMinutes);
    int nextSnooze = options[(currentIndex + 1) % options.length];
    setState(() {
      _snoozeMinutes = nextSnooze;
    });
    SettingsService().setSnoozeLength(nextSnooze);
  }
}
