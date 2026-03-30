import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/decision_service.dart';
import 'services/theme_service.dart';
import 'screens/home_screen.dart';

void main() => runApp(const TiebreakerApp());

class TiebreakerApp extends StatelessWidget {
  const TiebreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DecisionService()),
        ChangeNotifierProvider(create: (_) => ThemeService()),
      ],
      child: Consumer<ThemeService>(
        builder: (context, themeService, child) {
          return MaterialApp(
            title: 'The Tiebreaker',
            debugShowCheckedModeBanner: false,
            themeMode: themeService.themeMode,
            
            // Light Theme
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              colorSchemeSeed: const Color(0xFF70012B),
              scaffoldBackgroundColor: Colors.white,
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF70012B),
                foregroundColor: Colors.white,
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF70012B),
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            // Dark Theme
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFF70012B),
                onPrimary: Colors.white,
                secondary: Color(0xFF5D0124),
                surface: Color(0xFF130007),
                background: Color(0xFF000000),
                error: Color(0xFFD32F2F),
              ),
              scaffoldBackgroundColor: const Color(0xFF000000),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF25000E),
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF70012B),
                  foregroundColor: Colors.white,
                ),
              ),
              inputDecorationTheme: const InputDecorationTheme(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF70012B)),
                ),
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
