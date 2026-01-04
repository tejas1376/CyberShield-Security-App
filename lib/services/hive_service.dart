import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cyber_shield/models/vault_item.dart';

class HiveService {
  static const String vaultBoxName = 'vault';
  static const String settingsBoxName = 'settings';
  
  bool _isInitialized = false;
  
  // Initialize Hive - SIMPLIFIED WORKING VERSION
  Future<void> init() async {
    if (_isInitialized) return;
    
    try {
      // Initialize Hive with Flutter
      await Hive.initFlutter();
      
      debugPrint('✅ Hive.initFlutter() completed');
      
      // Register adapter
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(VaultItemAdapter());
        debugPrint('✅ VaultItemAdapter registered');
      }
      
      // Open boxes
      await Hive.openBox<VaultItem>(vaultBoxName);
      await Hive.openBox(settingsBoxName);
      
      _isInitialized = true;
      debugPrint('✅ Hive initialized successfully');
      debugPrint('📦 Vault box is ready');
      
    } catch (e) {
      debugPrint('❌ Hive initialization failed: $e');
      rethrow;
    }
  }
  
  // Get boxes
  Box<VaultItem> get vaultBox => Hive.box<VaultItem>(vaultBoxName);
  Box<dynamic> get settingsBox => Hive.box(settingsBoxName);
  
  bool get isInitialized => _isInitialized;
  
  // Test method
  Future<void> testHive() async {
    try {
      final testItem = VaultItem(
        id: 'test_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Test Item',
      );
      await vaultBox.put(testItem.id, testItem);
      debugPrint('✅ Test item added. Total: ${vaultBox.length}');
    } catch (e) {
      debugPrint('❌ Test failed: $e');
    }
  }
}