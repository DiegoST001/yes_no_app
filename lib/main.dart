import 'package:flutter/material.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Brightness _brightness = Brightness.dark;
  int _selectedTheme = 0;

  void _changeBrightness(Brightness b) {
    setState(() => _brightness = b);
  }

  void _setSelectedTheme(int selectedTheme) {
    setState(() => _selectedTheme = selectedTheme);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yes no App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme(
        brightness: _brightness,
        selectedTheme: _selectedTheme,
      ).themeData,
      home: ChatScreen(
        onBrightnessChanged: _changeBrightness,
        onSelectedTheme: _setSelectedTheme,
      ),
    );
  }
}
