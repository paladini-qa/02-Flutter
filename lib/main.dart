import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'config/debug_config.dart';
import 'screens/layout_demo_screen.dart';
import 'theme/app_theme.dart';

void main() {
  DebugConfig.configureDebugPrint();

  if (DebugConfig.isDebugMode) {
    debugPrint('Aplicativo iniciado em modo ${DebugConfig.getCurrentMode()}');
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  int _currentColorIndex = 0;

  final List<Color> _colorOptions = [
    Colors.blue,
    Colors.purple,
    Colors.green,
    Colors.orange,
    Colors.pink,
    Colors.teal,
    Colors.indigo,
    Colors.red,
  ];

  void _toggleTheme() {
    setState(() => _isDarkMode = !_isDarkMode);
  }

  void _changeColor() {
    setState(() =>
        _currentColorIndex = (_currentColorIndex + 1) % _colorOptions.length);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu App em Flutter ✨',
      theme: AppTheme.getTheme(_colorOptions[_currentColorIndex], _isDarkMode),
      darkTheme:
          AppTheme.getTheme(_colorOptions[_currentColorIndex], _isDarkMode),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      debugShowCheckedModeBanner: DebugConfig.showDebugBanner,
      debugShowMaterialGrid: DebugConfig.showMaterialGrid,
      showPerformanceOverlay: DebugConfig.showPerformanceOverlay,
      showSemanticsDebugger: DebugConfig.showSemanticsDebugger,
      home: LayoutDemoScreen(
        isDarkMode: _isDarkMode,
        currentColorIndex: _currentColorIndex,
        colorOptions: _colorOptions,
        onToggleTheme: _toggleTheme,
        onChangeColor: _changeColor,
      ),
    );
  }
}
