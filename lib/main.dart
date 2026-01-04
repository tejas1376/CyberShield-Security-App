import 'package:cyber_shield/pages/main_page.dart';
import 'package:cyber_shield/provider/auth_provider.dart';
import 'package:cyber_shield/provider/vault_provider.dart';
import 'package:cyber_shield/services/hive_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    final hiveService = HiveService();
    await hiveService.init();
    debugPrint('Hive initialized successfully');
  } catch (e) {
    debugPrint('Hive intialization error: $e');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => VaultProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(),
        home: const MainScreen(),
      ),
    );
  }
}