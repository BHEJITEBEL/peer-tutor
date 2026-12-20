import 'package:flutter/material.dart';
import 'package:tutor_board/screens/shell_screen.dart';
import 'package:tutor_board/theme/app_theme.dart';

void main() => runApp(const TutorBoardApp());

class TutorBoardApp extends StatelessWidget {
  const TutorBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TutorBoard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const ShellScreen(),
    );
  }
}
