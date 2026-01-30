
import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const PoseyApp());
}

class PoseyApp extends StatelessWidget {
  const PoseyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Posey',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF20D0D),
          primary: const Color(0xFFF20D0D),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 1,
          surfaceTintColor: Colors.transparent,
          centerTitle: false,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF20D0D),
              );
            }
            return const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: Color(0xFFF20D0D), size: 28);
            }
            return const IconThemeData(color: Colors.grey, size: 28);
          }),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
