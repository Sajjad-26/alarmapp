import 'package:flutter/material.dart';
import 'package:alarm/alarm.dart';
import 'package:intl/intl.dart';

class AlarmTile extends StatelessWidget {
  final AlarmSettings alarm;
  final VoidCallback onTap;

  const AlarmTile({super.key, required this.alarm, required this.onTap});

  String _timeUntilAlarm(DateTime alarmTime) {
    final now = DateTime.now();
    final diff = alarmTime.difference(now);

    if (diff.isNegative) return 'Ringing...';

    final hours = diff.inHours;
    final minutes = diff.inMinutes.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m from now';
    } else if (minutes > 0) {
      return '${minutes}m from now';
    } else {
      return 'Less than a minute';
    }
  }

  @override
  Widget build(BuildContext context) {
    final DateTime dateTime = alarm.dateTime;
    final String timeStr = DateFormat('h:mm').format(dateTime);
    final String amPm = DateFormat('a').format(dateTime).toLowerCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E22),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _timeUntilAlarm(dateTime),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            timeStr,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 56,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            amPm,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Swipe hint icon instead of non-functional switch
                const Icon(
                  Icons.alarm_on_rounded,
                  color: Color(0xFFD0BCFF),
                  size: 28,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
