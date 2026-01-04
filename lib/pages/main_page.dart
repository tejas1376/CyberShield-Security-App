import 'package:cyber_shield/pages/centre_page.dart';
import 'package:cyber_shield/pages/dashboard_page.dart';
import 'package:cyber_shield/pages/vault_page.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final screens = const [
    DashboardPage(),
    CentrePage(),
    VaultScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xFF0A0A0F),
        selectedItemColor: Color(0xFF00D4FF),
        unselectedItemColor: Color(0xFFE0E0FF),
        onTap: (index) {
          if (index == 1) {
            return;
          }
          setState(() {
            currentIndex = index;
          });
        },
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.space_dashboard_rounded), label: "Dashboard"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.security), label: ''
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wallet_outlined), label: "Vault"
          ),
        ],
      ),
    );
  }
}