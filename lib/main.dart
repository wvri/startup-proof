import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'app_state.dart';
import 'stores/goals_store.dart';
import 'screens/welcome_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GoalsStore store = GoalsStore();

  @override
  Widget build(BuildContext context) {
    return AppState(
      store: store,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: const WelcomeScreen(),
      ),
    );
  }
}