// lib/main.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'services/supabase_service.dart';
import 'widgets/mobile_frame.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  runApp(EssenceVapeApp(isLoggedIn: SupabaseService.isLoggedIn));
}

class EssenceVapeApp extends StatelessWidget {
  final bool isLoggedIn;
  const EssenceVapeApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MobileFrame(
      child: MaterialApp(
        title: 'Essence Vape Journal',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFC9A84C),
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: const Color(0xFF0D0D0D),
          textTheme: GoogleFonts.ralewayTextTheme(
            ThemeData.dark().textTheme,
          ),
          useMaterial3: true,
        ),
        home: isLoggedIn ? const HomeScreen() : const LoginScreen(),
      ),
    );
  }
}
