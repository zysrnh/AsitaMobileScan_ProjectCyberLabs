import 'dart:convert';

import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/extensions/mediaquery_extensions.dart';
import 'package:cl_alco_ticketing_mobile/extensions/theme_extensions.dart';
import 'package:cl_alco_ticketing_mobile/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String name = 'Guest';
  @override
  void initState() {
    super.initState();

    final userJson = context.read<AuthProvider>().userData;
    final user = userJson != null ? jsonDecode(userJson) : null;
    AppLogger.debug('user', user);
    // TODO This doesnt initialized during first login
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
        title: Text("Beranda"),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Selamat Datang,', style: context.textTheme.titleMedium),
                SizedBox(height: context.mediaQuery.height * .02),
                Text(name, style: context.textTheme.headlineSmall),
                SizedBox(height: context.mediaQuery.height * .02),
                ElevatedButton(
                  onPressed: () => context.read<AuthProvider>().logout(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade700,
                    foregroundColor: Colors.white,
                  ),
                  child: Text('Logout'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}