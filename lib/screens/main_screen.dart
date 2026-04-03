import 'package:cl_alco_ticketing_mobile/screens/tabs/home_screen.dart';
import 'package:cl_alco_ticketing_mobile/screens/tabs/scanner_screen.dart';
import 'package:cl_alco_ticketing_mobile/screens/tabs/history_screen.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with WidgetsBindingObserver {
  int _selectedIndex = 0;

  // Warna tema Asita
  static const Color primaryBlue = Color(0xFF2A348D);
  static const Color darkBlue = Color(0xFF1E266D);
  static const Color lightBlue = Color(0xFF3A49C9);
  static const Color white = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [HomeScreen(), ScannerScreen(), HistoryScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedIndex: _selectedIndex,
        indicatorColor: lightBlue.withOpacity(0.2),
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: <Widget>[
          NavigationDestination(
            selectedIcon: Icon(
              Icons.home,
              color: primaryBlue,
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
              color: primaryBlue,
              size: 28,
            ),
            icon: Icon(
              Icons.qr_code_scanner_outlined,
              color: Colors.grey.shade600,
              size: 24,
            ),
            label: 'Scan QR',
          ),
          NavigationDestination(
            selectedIcon: Icon(
              Icons.history,
              color: primaryBlue,
              size: 28,
            ),
            icon: Icon(
              Icons.history,
              color: Colors.grey.shade600,
              size: 24,
            ),
            label: 'Histori',
          ),
        ],
      ),
    );
  }
}