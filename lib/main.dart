import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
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
    // Warna tema Asita
    const Color primaryBlue = Color(0xFF2A348D);
    const Color darkBlue = Color(0xFF1E266D);
    const Color white = Color(0xFFFFFFFF);

    return ChangeNotifierProvider(
      create: (context) => AuthProvider()..checkAuthStatus(),
      child: MaterialApp(
        title: 'ASITA Scanner',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: primaryBlue,
            primary: primaryBlue,
            secondary: darkBlue,
          ),
          textTheme: GoogleFonts.poppinsTextTheme(),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              backgroundColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return Colors.grey.shade400;
                }
                return primaryBlue;
              }),
              foregroundColor: WidgetStateColor.resolveWith(
                    (states) => white,
              ),
              shape: const WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: primaryBlue,
            titleTextStyle: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: white,
            ),
            actionsIconTheme: const IconThemeData(color: white),
            centerTitle: true,
          ),
          navigationBarTheme: NavigationBarThemeData(
            backgroundColor: white,
            indicatorColor: primaryBlue.withOpacity(0.2),
            iconTheme: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const IconThemeData(color: primaryBlue);
              }
              return IconThemeData(color: Colors.grey.shade600);
            }),
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return GoogleFonts.poppins(
                  color: primaryBlue,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                );
              }
              return GoogleFonts.poppins(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              );
            }),
          ),
        ),
        home: Consumer<AuthProvider>(
          builder: (context, value, child) {
            if (!value.isInitialized) {
              return const SplashScreen();
            }
            return value.isLoggedIn ? const MainScreen() : const LoginScreen();
          },
        ),
        routes: {
          AppRoutes.splash: (context) => const SplashScreen(),
          AppRoutes.login: (context) => const LoginScreen(),
          AppRoutes.main: (context) => const MainScreen(),
          AppRoutes.scanResult: (context) => const ScanResultScreen(),
        },
      ),
    );
  }
}