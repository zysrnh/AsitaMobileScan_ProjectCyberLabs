import 'dart:convert';

import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/extensions/mediaquery_extensions.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String name = 'Guest';

  // Warna tema Mitsubishi
  static const Color primaryRed = Color(0xFFCC0000);
  static const Color darkRed = Color(0xFF990000);
  static const Color lightRed = Color(0xFFE60000);
  static const Color white = Color(0xFFFFFFFF);

  @override
  void initState() {
    super.initState();

    final userJson = context.read<AuthProvider>().userData;
    final user = userJson != null ? jsonDecode(userJson) : null;
    AppLogger.debug('user', user);
    name = user?['name'] ?? 'Guest';
  }

  void initUser() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // AppLogger.debug(prefs.getString(AuthProvider.userName) ?? 'User is null');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.qr_code_scanner,
              color: white,
              size: 20,
            ),
            SizedBox(width: 8),
            Text(
              "MITSUBISHI",
              style: GoogleFonts.poppins().copyWith(
                color: white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
                letterSpacing: 1,
              ),
            ),
            SizedBox(width: 6),
            Text(
              "TEST DRIVE",
              style: GoogleFonts.poppins().copyWith(
                color: white.withOpacity(0.9),
                fontWeight: FontWeight.w600,
                fontSize: 18,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        backgroundColor: primaryRed,
        foregroundColor: white,
        elevation: 2,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              primaryRed.withOpacity(0.05),
              lightRed.withOpacity(0.05),
            ],
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Icon dekoratif
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          primaryRed.withOpacity(0.15),
                          lightRed.withOpacity(0.1),
                        ],
                      ),
                      border: Border.all(
                        color: primaryRed,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryRed.withOpacity(0.2),
                          blurRadius: 15,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.person,
                      size: 45,
                      color: primaryRed,
                    ),
                  ),
                  SizedBox(height: context.mediaQuery.height * .04),

                  // Welcome text
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.waving_hand,
                        color: lightRed,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Selamat Datang',
                        style: GoogleFonts.poppins().copyWith(
                          color: primaryRed,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.mediaQuery.height * .015),

                  Text(
                    name,
                    style: GoogleFonts.poppins().copyWith(
                      color: primaryRed,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: context.mediaQuery.height * .01),

                  // Subtitle
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: lightRed.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: lightRed.withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Admin Test Drive',
                      style: GoogleFonts.poppins().copyWith(
                        color: primaryRed,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: context.mediaQuery.height * .04),

                  // Divider dekoratif
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 3,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              primaryRed,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.circle,
                        size: 10,
                        color: primaryRed,
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 50,
                        height: 3,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              primaryRed,
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.mediaQuery.height * .04),

                  // Info card
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 40),
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: lightRed.withOpacity(0.5),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryRed.withOpacity(0.1),
                          blurRadius: 15,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.qr_code_scanner,
                          color: primaryRed,
                          size: 40,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Gunakan tab Scan QR',
                          style: GoogleFonts.poppins().copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: primaryRed,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'untuk memindai QR Code peserta',
                          style: GoogleFonts.poppins().copyWith(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.mediaQuery.height * .04),

                  // Logout Button
                  ElevatedButton(
                    onPressed: () => context.read<AuthProvider>().logout(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryRed,
                      foregroundColor: white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 4,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.logout, size: 18),
                        SizedBox(width: 10),
                        Text(
                          'Logout',
                          style: GoogleFonts.poppins().copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}