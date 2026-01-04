import 'package:cyber_shield/widgets/hardware_audit_card.dart';
import 'package:cyber_shield/widgets/network_intel_card.dart';
import 'package:cyber_shield/widgets/security_news_card.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFF12121F),

      appBar: AppBar(
        backgroundColor: const Color(0xFF12121F),
        title: Text(
          'Dashboard',
          style: TextStyle(
            color: Color(0xFFE0E0FF),
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const HardwareAuditCard(),
                  const SizedBox(height: 4.5),
                  const NetworkIntelCard(),
                  const SizedBox(height: 4.5),
                  const SecurityNewsCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}