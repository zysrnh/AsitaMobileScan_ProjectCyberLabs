import 'package:cl_alco_ticketing_mobile/config/app_routes.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _visible = false;

  // Warna tema Alcomedia
  static const Color primaryBlue = Color(0xFF28377a);
  static const Color lightBlue = Color(0xFF3d4d9a);
  static const Color accentBlue = Color(0xFF5068c7);
  static const Color white = Color(0xFFFFFFFF);
  static const Color darkBlue = Color(0xFF1a2550);

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _visible = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              darkBlue,
              primaryBlue,
              primaryBlue.withOpacity(0.9),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 9,
                child: AnimatedOpacity(
                  opacity: _visible ? 1.0 : 0.0,
                  duration: Duration(milliseconds: 800),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Logo Container
                      AnimatedScale(
                        scale: _visible ? 1.0 : 0.8,
                        duration: Duration(milliseconds: 800),
                        child: Container(
                          padding: EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 25,
                                offset: Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/images/Logo-Alco.png',
                            width: screenWidth * 0.4,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(height: 50),

                      // Title Section
                      AnimatedSlide(
                        offset: _visible ? Offset.zero : Offset(0, 0.3),
                        duration: Duration(milliseconds: 800),
                        child: Column(
                          children: [
                            // Main Title
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.confirmation_number,
                                  color: white,
                                  size: 28,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "ALCOMEDIA",
                                  style: GoogleFonts.poppins().copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 46,
                                    color: white,
                                    letterSpacing: 4,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.3),
                                        offset: Offset(2, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(width: 12),
                                Icon(
                                  Icons.confirmation_number,
                                  color: white,
                                  size: 28,
                                ),
                              ],
                            ),
                            SizedBox(height: 8),

                            // Subtitle Text
                            Text(
                              "TICKETING",
                              style: GoogleFonts.poppins().copyWith(
                                color: white.withOpacity(0.85),
                                fontSize: 32,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 6,
                              ),
                            ),
                            SizedBox(height: 16),

                            // Decorative divider
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 40,
                                  height: 2,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        white,
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(
                                  Icons.circle,
                                  size: 8,
                                  color: white,
                                ),
                                SizedBox(width: 8),
                                Container(
                                  width: 40,
                                  height: 2,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        white,
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),

                            // System Title
                            Text(
                              "Event Management System",
                              style: GoogleFonts.poppins().copyWith(
                                color: white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 2,
                              ),
                            ),
                            SizedBox(height: 24),

                            // Description
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: white.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                "Powered by Alcomedia",
                                style: GoogleFonts.poppins().copyWith(
                                  fontSize: 13,
                                  color: white.withOpacity(0.9),
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Footer
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Decorative line
                    Container(
                      width: screenWidth * 0.5,
                      height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            white,
                            white.withOpacity(0.6),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Copyright
                    Text(
                      "Copyright © 2025 Alcomedia",
                      style: GoogleFonts.poppins().copyWith(
                        fontSize: 11,
                        color: white.withOpacity(0.7),
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 4),

                    Text(
                      "Professional Ticketing System",
                      style: GoogleFonts.poppins().copyWith(
                        fontSize: 10,
                        color: white.withOpacity(0.6),
                        fontWeight: FontWeight.w300,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}