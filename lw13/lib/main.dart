import 'package:flutter/material.dart';
import 'screens/photo_diary_screen.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PhotoDiaryApp());
}

class PhotoDiaryApp extends StatelessWidget {
  const PhotoDiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Narxoz Journal',
      debugShowCheckedModeBanner: false,
      theme: journalTheme(),
      home: const PhotoDiaryScreen(),
    );
  }
}
