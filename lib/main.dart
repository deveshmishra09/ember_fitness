  // import 'package:ember_fitness/screens/login_screen.dart';
  import 'package:firebase_core/firebase_core.dart';
  import 'package:flutter/material.dart';
  import 'package:google_fonts/google_fonts.dart';
  import 'package:ember_fitness/widgets/common/auth_gate.dart';

  import 'firebase_options.dart';

  Future<void> main() async {
    WidgetsFlutterBinding.ensureInitialized();

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    runApp(const MyApp());
  }

  class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ember Fitness',

        theme: ThemeData(
          fontFamily: 'Loto',
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFF47E43),
          ),
          textTheme: GoogleFonts.interTextTheme().copyWith(
            bodyMedium: GoogleFonts.interTextTheme()
                .bodyMedium
                ?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
          ),
        ),

        home: const AuthGate(),
      );
    }
  }