import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'screens/main_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PaySafeApp());
}

class PaySafeApp extends StatefulWidget {
  const PaySafeApp({super.key});

  @override
  State<PaySafeApp> createState() => _PaySafeAppState();
}

class _PaySafeAppState extends State<PaySafeApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _appState,
      child: AnimatedBuilder(
        animation: _appState,
        builder: (context, _) => MaterialApp(
          title: 'PaySafe',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: _appState.isAuthenticated ? const MainShell() : const AuthScreen(),
        ),
      ),
    );
  }
}
