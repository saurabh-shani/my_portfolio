import 'package:flutter/material.dart';
import 'package:my_portfolio_web/screens/portfolio_screen.dart';
import 'package:my_portfolio_web/themes/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;
  String _accentName = 'Purple';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    final savedMode = prefs.getString('themeMode');
    final savedAccent = prefs.getString('accentColor');

    if (!mounted) return;

    setState(() {
      _themeMode = switch (savedMode) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

      if (AppTheme.accentColors.containsKey(savedAccent)) {
        _accentName = savedAccent!;
      }
    });
  }

  Future<void> _changeThemeMode(ThemeMode mode) async {
    setState(() => _themeMode = mode);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('themeMode', mode.name);
  }

  Future<void> _changeAccentColor(String name) async {
    setState(() => _accentName = name);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('accentColor', name);
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppTheme.accentColors[_accentName]!;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Developer Portfolio',
      theme: AppTheme.light(accent),
      darkTheme: AppTheme.dark(accent),
      themeMode: _themeMode,
      home: PortfolioScreen(
        themeMode: _themeMode,
        accentName: _accentName,
        accentColors: AppTheme.accentColors,
        onThemeChanged: _changeThemeMode,
        onAccentChanged: _changeAccentColor,
      ),
    );
  }
}
