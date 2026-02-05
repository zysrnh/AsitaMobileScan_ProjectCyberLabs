import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/screens/login_screen.dart';
import 'package:cl_alco_ticketing_mobile/screens/main_screen.dart';
import 'package:cl_alco_ticketing_mobile/screens/scan_result_screen.dart';
import 'package:cl_alco_ticketing_mobile/screens/splash_screen.dart';
import 'package:cl_alco_ticketing_mobile/config/app_routes.dart';
import 'package:cl_alco_ticketing_mobile/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() {
  AppLogger.configure(isProduction: false);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthProvider()..checkAuthStatus(),
      child: MaterialApp(
        title: 'BNI UNITY EVENT',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF174492)),
          textTheme: GoogleFonts.interTextTheme(),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              backgroundColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return Colors.grey.shade400;
                }

                return Colors.red.shade700; // TAMBAHKAN SEMICOLON DI SINI
              }),
              foregroundColor: WidgetStateColor.resolveWith(
                    (states) => Colors.white,
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.blue.shade900,
            titleTextStyle: GoogleFonts.inter( // GANTI context.textTheme
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
            actionsIconTheme: IconThemeData(color: Colors.white),
            centerTitle: true,
          ),
          navigationBarTheme: NavigationBarThemeData(
            backgroundColor: Colors.blue.shade900,
            indicatorColor: Colors.white,
            iconTheme: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return IconThemeData(color: Colors.black);
              }
              return IconThemeData(color: Colors.white);
            }),
            labelTextStyle: WidgetStatePropertyAll(
              TextStyle(color: Colors.white),
            ),
          ),
        ),
        home: Consumer<AuthProvider>(
          builder: (context, value, child) {
            if (!value.isInitialized) {
              return SplashScreen();
            }

            return value.isLoggedIn ? MainScreen() : LoginScreen();
          },
        ),
        routes: {
          AppRoutes.splash: (context) => SplashScreen(),
          AppRoutes.login: (context) => LoginScreen(),
          AppRoutes.main: (context) => MainScreen(),
          AppRoutes.scanResult: (context) => ScanResultScreen(),
        },
      ),
    );
  }
}