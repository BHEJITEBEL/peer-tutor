import 'package:flutter/material.dart';
import 'package:tutor_board/app/app_theme.dart';
import 'package:tutor_board/screens/shell_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TutorBoardApp());
}

class TutorBoardApp extends StatelessWidget {
  const TutorBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TutorBoard',
      debugShowCheckedModeBanner: false,
      theme: buildTutorBoardTheme(),
      home: const ShellScreen(),
    );
  }
}
