import 'package:cl_alco_ticketing_mobile/screens/tabs/home_screen.dart';
import 'package:cl_alco_ticketing_mobile/screens/tabs/scanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with WidgetsBindingObserver {
  int _selectedIndex = 0;

  // Warna tema Mitsubishi
  static const Color primaryRed = Color(0xFFCC0000);
  static const Color darkRed = Color(0xFF990000);
  static const Color lightRed = Color(0xFFE60000);
  static const Color white = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [HomeScreen(), ScannerScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedIndex: _selectedIndex,
        indicatorColor: lightRed.withOpacity(0.2),
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: <Widget>[
          NavigationDestination(
            selectedIcon: Icon(
              Icons.home,
              color: primaryRed,
              size: 28,
            ),
            icon: Icon(
              Icons.home_outlined,
              color: Colors.grey.shade600,
              size: 24,
            ),
            label: 'Home',
          ),
          NavigationDestination(
            selectedIcon: Icon(
              Icons.qr_code_scanner,
              color: primaryRed,
              size: 28,
            ),
            icon: Icon(
              Icons.qr_code_scanner_outlined,
              color: Colors.grey.shade600,
              size: 24,
            ),
            label: 'Scan QR',
          ),
        ],
      ),
    );
  }
}