import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'screens/confirmation_screen.dart';
import 'screens/form_screen.dart';

void main() {
  runApp(const Week15App());
}

/// App root: registers the named routes.
class Week15App extends StatelessWidget {
  const Week15App({super.key});

  static const Color brandRed = Color(0xFFB83A2A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 15 Navigation and Forms',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brandRed,
          primary: brandRed,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      initialRoute: AppRoutes.form,
      routes: {
        AppRoutes.form: (context) => const FormScreen(),
        AppRoutes.confirmation: (context) => const ConfirmationScreen(),
      },
    );
  }
}
