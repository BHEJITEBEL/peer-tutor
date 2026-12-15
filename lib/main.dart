import 'package:flutter/material.dart';
import 'package:tutor_board/screens/shell_screen.dart';

void main() => runApp(const TutorBoardApp());

class TutorBoardApp extends StatelessWidget {
  const TutorBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TutorBoard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ShellScreen(),
    );
  }
}
