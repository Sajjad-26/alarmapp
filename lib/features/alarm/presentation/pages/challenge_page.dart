import 'package:flutter/material.dart';
import 'package:alarm/alarm.dart';
import 'package:alarm_hello_world/core/theme/app_theme.dart';
import 'dart:ui';
import 'dart:math';
import '../../../../core/services/settings_service.dart';

class CodingChallenge {
  final String question;
  final String answer;
  final String difficulty;
  final String category;

  CodingChallenge(this.question, this.answer, this.difficulty, this.category);
}

final challenges = [
  // PYTHON
  CodingChallenge(
    'Exactly: Print string "Hi" (double quotes)',
    'print("Hi")',
    'Easy',
    'Python',
  ),
  CodingChallenge(
    'Exactly: Get length of list "L" using function',
    'len(L)',
    'Medium',
    'Python',
  ),
  CodingChallenge(
    'Exactly: Define function "add" with args a, b returning a+b (no types, return on next line)',
    'def add(a, b):\n    return a+b',
    'Hard',
    'Python',
  ),
  CodingChallenge(
    'Exactly: Check if integer 5 is in list "L"',
    '5 in L',
    'Easy',
    'Python',
  ),
  CodingChallenge(
    'Exactly: Access first element of list "L" using brackets',
    'L[0]',
    'Easy',
    'Python',
  ),

  // JAVASCRIPT
  CodingChallenge(
    'Exactly: Get length of array "arr" using property',
    'arr.length',
    'Easy',
    'JavaScript',
  ),
  CodingChallenge(
    'Exactly: Arrow func taking no args returning 5',
    '() => 5',
    'Medium',
    'JavaScript',
  ),
  CodingChallenge(
    'Exactly: Check strict equality of x and 5',
    'x === 5',
    'Medium',
    'JavaScript',
  ),
  CodingChallenge(
    'Exactly: Parse string "s" to integer using JS global func',
    'parseInt(s)',
    'Easy',
    'JavaScript',
  ),
  CodingChallenge(
    'Exactly: Access first char of string "s" using brackets',
    's[0]',
    'Medium',
    'JavaScript',
  ),

  // JAVA
  CodingChallenge(
    'Exactly: Print line "Hi" to console in Java (double quotes)',
    'System.out.println("Hi");',
    'Easy',
    'Java',
  ),
  CodingChallenge(
    'Exactly: Declare integer variable x equal to 5',
    'int x = 5;',
    'Easy',
    'Java',
  ),
  CodingChallenge(
    'Exactly: Instantiate new Object "Box" with no args',
    'new Box()',
    'Medium',
    'Java',
  ),
  CodingChallenge(
    'Exactly: Get length property of array "arr"',
    'arr.length',
    'Medium',
    'Java',
  ),
  CodingChallenge(
    'Exactly: Call length method on string "s"',
    's.length()',
    'Medium',
    'Java',
  ),

  // KOTLIN
  CodingChallenge(
    'Exactly: Declare read-only variable x equal to 5 (type inferred)',
    'val x = 5',
    'Easy',
    'Kotlin',
  ),
  CodingChallenge(
    'Exactly: Declare mutable variable y equal to 10 (type inferred)',
    'var y = 10',
    'Medium',
    'Kotlin',
  ),
  CodingChallenge(
    'Exactly: Print line "Hi" in Kotlin (double quotes)',
    'println("Hi")',
    'Easy',
    'Kotlin',
  ),
  CodingChallenge(
    'Exactly: Filter list "L" for non-nulls using stdlib func',
    'L.filterNotNull()',
    'Hard',
    'Kotlin',
  ),
  CodingChallenge(
    'Exactly: Check if x is of type String',
    'x is String',
    'Medium',
    'Kotlin',
  ),

  // SQL
  CodingChallenge(
    'Exactly: Select all columns from users table (all caps keywords)',
    'SELECT * FROM users',
    'Easy',
    'SQL',
  ),
  CodingChallenge(
    'Exactly: Select all from users where age is 18 (all caps keywords)',
    'SELECT * FROM users WHERE age = 18',
    'Medium',
    'SQL',
  ),
  CodingChallenge(
    'Exactly: Count all rows in users table (all caps keywords)',
    'SELECT COUNT(*) FROM users',
    'Medium',
    'SQL',
  ),
  CodingChallenge(
    'Exactly: Delete user with id 1 (all caps keywords)',
    'DELETE FROM users WHERE id = 1',
    'Hard',
    'SQL',
  ),
  CodingChallenge(
    'Exactly: Order by name ascending (all caps keywords)',
    'ORDER BY name ASC',
    'Easy',
    'SQL',
  ),

  // C
  CodingChallenge(
    'Exactly: Print "Hi" without newline in C (double quotes)',
    'printf("Hi");',
    'Easy',
    'C',
  ),
  CodingChallenge(
    'Exactly: Declare integer x equal to 5',
    'int x = 5;',
    'Easy',
    'C',
  ),
  CodingChallenge(
    'Exactly: Include standard I/O library using angle brackets',
    '#include <stdio.h>',
    'Medium',
    'C',
  ),
  CodingChallenge('Exactly: Dereference pointer p', '*p', 'Medium', 'C'),
  CodingChallenge(
    'Exactly: Size in bytes of type int',
    'sizeof(int)',
    'Hard',
    'C',
  ),

  // C++
  CodingChallenge(
    'Exactly: Print "Hi" using cout without newline (double quotes)',
    'std::cout << "Hi";',
    'Easy',
    'C++',
  ),
  CodingChallenge(
    'Exactly: Declare std string named s',
    'std::string s;',
    'Easy',
    'C++',
  ),
  CodingChallenge(
    'Exactly: Declare std vector of ints named v',
    'std::vector<int> v;',
    'Medium',
    'C++',
  ),
  CodingChallenge(
    'Exactly: Use entire standard namespace',
    'using namespace std;',
    'Easy',
    'C++',
  ),
  CodingChallenge(
    'Exactly: Instantiate new Box on heap with no args',
    'new Box()',
    'Hard',
    'C++',
  ),

  // RUST
  CodingChallenge(
    'Exactly: Print line "Hi" in Rust (double quotes)',
    'println!("Hi");',
    'Easy',
    'Rust',
  ),
  CodingChallenge(
    'Exactly: Declare immutable variable x equal to 5 (type inferred)',
    'let x = 5;',
    'Easy',
    'Rust',
  ),
  CodingChallenge(
    'Exactly: Declare mutable variable y equal to 10 (type inferred)',
    'let mut y = 10;',
    'Medium',
    'Rust',
  ),
  CodingChallenge(
    'Exactly: Rust function "add" taking i32 a, b returning i32 a+b',
    'fn add(a: i32, b: i32) -> i32 { a + b }',
    'Hard',
    'Rust',
  ),
  CodingChallenge(
    'Exactly: Unwrap Option named opt',
    'opt.unwrap()',
    'Medium',
    'Rust',
  ),

  // DART
  CodingChallenge(
    'Exactly: Declare final variable x equal to 5 (type inferred)',
    'final x = 5;',
    'Easy',
    'Dart',
  ),
  CodingChallenge(
    'Exactly: Call function init with no args',
    'init()',
    'Medium',
    'Dart',
  ),
  CodingChallenge(
    'Exactly: Parse string s to int throwing on error',
    'int.parse(s)',
    'Easy',
    'Dart',
  ),
  CodingChallenge(
    'Exactly: Try parsing string s to int returning null on error',
    'int.tryParse(s)',
    'Medium',
    'Dart',
  ),
  CodingChallenge(
    'Exactly: Declare empty final list L using brackets',
    'final L = [];',
    'Easy',
    'Dart',
  ),

  // FLUTTER
  CodingChallenge(
    'Exactly: Create Text widget with string "Hi" (double quotes)',
    'Text("Hi")',
    'Easy',
    'Flutter',
  ),
  CodingChallenge(
    'Exactly: Center widget with child Text("Hi")',
    'Center(child: Text("Hi"))',
    'Medium',
    'Flutter',
  ),
  CodingChallenge(
    'Exactly: SizedBox with width 10',
    'SizedBox(width: 10)',
    'Hard',
    'Flutter',
  ),
  CodingChallenge(
    'Exactly: Padding widget with 8px on all sides',
    'Padding(padding: EdgeInsets.all(8))',
    'Easy',
    'Flutter',
  ),
];

class ChallengePage extends StatefulWidget {
  final AlarmSettings alarmSettings;

  const ChallengePage({super.key, required this.alarmSettings});

  @override
  State<ChallengePage> createState() => _ChallengePageState();
}

class _ChallengePageState extends State<ChallengePage> {
  final TextEditingController _codeController = TextEditingController();
  late CodingChallenge currentChallenge;
  String errorMsg = '';

  @override
  void initState() {
    super.initState();
    String diff = SettingsService().challengeDifficulty;
    List<String> userCats = SettingsService().selectedCategories;

    var filtered = challenges.where((c) {
      bool diffMatch = c.difficulty == diff;
      bool catMatch = userCats.contains(c.category);
      return diffMatch && catMatch;
    }).toList();

    // Fallback if no exact match for diff + cat
    if (filtered.isEmpty) {
      filtered = challenges
          .where((c) => userCats.contains(c.category))
          .toList();
    }
    if (filtered.isEmpty) {
      filtered = challenges.where((c) => c.difficulty == diff).toList();
    }
    if (filtered.isEmpty) {
      filtered = challenges;
    }

    currentChallenge = filtered[Random().nextInt(filtered.length)];
  }

  bool _checkAnswer(String input) {
    String expected = currentChallenge.answer;
    String user = input;

    // For SQL, we keep spaces but just trim ends since SQL heavily relies on spaces.
    // For every other language, we completely strip all whitespace to prevent
    // failing on things like `arr.length` vs `arr . length`
    if (currentChallenge.category != 'SQL') {
      expected = expected.replaceAll(RegExp(r'\s+'), '');
      user = user.replaceAll(RegExp(r'\s+'), '');
    } else {
      expected = expected.trim();
      user = user.trim();
    }

    return user == expected;
  }

  void verifyAndDismiss() async {
    final input = _codeController.text;
    if (_checkAnswer(input)) {
      // Correct! Dismiss alarm
      await Alarm.stop(widget.alarmSettings.id);
      if (mounted) Navigator.pop(context);
    } else {
      setState(() {
        errorMsg = 'Syntax Error! Keep Trying...';
        _codeController.clear();
      });
    }
  }

  void verifyAndSnooze() async {
    final input = _codeController.text;
    if (_checkAnswer(input)) {
      // Correct! Snooze alarm for SettingsService snooze length
      final snoozeMin = SettingsService().snoozeLengthMinutes;
      final snoozedSettings = widget.alarmSettings.copyWith(
        dateTime: DateTime.now().add(Duration(minutes: snoozeMin)),
      );
      await Alarm.set(alarmSettings: snoozedSettings);
      await Alarm.stop(widget.alarmSettings.id);
      if (mounted) Navigator.pop(context);
    } else {
      setState(() {
        errorMsg = 'Syntax Error! Keep Trying...';
        _codeController.clear();
      });
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Gradient & Glows
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F1014), Color(0xFF1A1B23)],
              ),
            ),
          ),
          // Massive Red Pulsating Glow (since it's an alarm)
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.errorColor.withValues(alpha: 0.15),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  const Icon(
                    Icons.terminal_rounded,
                    size: 64,
                    color: AppTheme.errorColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'WAKE UP NEO',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                    ),
                  ),
                  const Text(
                    'SOLVE TO DISMISS',
                    style: TextStyle(
                      color: AppTheme.errorColor,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 48),

                  // Glass Challenge Panel
                  ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryColor.withValues(
                                      alpha: 0.2,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    currentChallenge.category.toUpperCase(),
                                    style: const TextStyle(
                                      color: AppTheme.primaryColor,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '// ${currentChallenge.difficulty}',
                                  style: TextStyle(
                                    fontFamily: 'Fira Code',
                                    color: Colors.white24,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Text(
                              currentChallenge.question,
                              style: const TextStyle(
                                fontFamily: 'Fira Code',
                                color: Colors.white,
                                fontSize: 18,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white10),
                              ),
                              child: TextField(
                                controller: _codeController,
                                style: const TextStyle(
                                  fontFamily: 'Fira Code',
                                  color: AppTheme.secondaryColor,
                                  fontSize: 16,
                                ),
                                decoration: const InputDecoration(
                                  hintText: '// type your code...',
                                  hintStyle: TextStyle(
                                    fontFamily: 'Fira Code',
                                    color: Colors.white24,
                                    fontSize: 16,
                                  ),
                                  border: InputBorder.none,
                                ),
                                autocorrect: false,
                                enableSuggestions: false,
                                keyboardType: TextInputType.multiline,
                                maxLines: null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  if (errorMsg.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.errorColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.errorColor.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          errorMsg,
                          style: const TextStyle(
                            color: AppTheme.errorColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 48),

                  Row(
                    children: [
                      Expanded(
                        child: _buildActionButton(
                          label: 'SNOOZE',
                          onPressed: verifyAndSnooze,
                          isPrimary: false,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildActionButton(
                          label: 'DISMISS',
                          onPressed: verifyAndDismiss,
                          isPrimary: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
    required bool isPrimary,
  }) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: isPrimary
              ? AppTheme.errorColor
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isPrimary
                ? AppTheme.errorColor
                : Colors.white.withValues(alpha: 0.1),
          ),
          boxShadow: isPrimary
              ? [
                  BoxShadow(
                    color: AppTheme.errorColor.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
