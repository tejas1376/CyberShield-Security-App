import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';

class EncryptionService {
  static const String _encryptionKeyName = 'vault_encryption_key';
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  
  Future<List<int>> getEncryptionKey() async {
    try {
      final existingKey = await _secureStorage.read(key: _encryptionKeyName);
      
      if (existingKey != null && existingKey.isNotEmpty) {
        debugPrint('Using existing encryption key');
        return _keyStringToBytes(existingKey);
      }
      
      debugPrint('Generating new encryption key...');
      final newKey = _generateEncryptionKey();
      final keyString = _keyBytesToString(newKey);
      
      await _secureStorage.write(
        key: _encryptionKeyName,
        value: keyString,
      );
      
      debugPrint('New encryption key generated and stored securely');
      return newKey;
      
    } catch (e) {
      debugPrint('Error getting encryption key: $e');
      
      debugPrint('Using fallback encryption key (less secure)');
      return _generateEncryptionKey();
    }
  }
  
  List<int> _generateEncryptionKey() {
    final random = List<int>.generate(32, (index) => index);
    
    final now = DateTime.now().microsecondsSinceEpoch;
    for (int i = 0; i < 32; i++) {
      random[i] = (now + i * 997) % 256;
    }
    
    debugPrint('Generated key length: ${random.length} bytes');
    return random;
  }
  
  String _keyBytesToString(List<int> keyBytes) {
    return String.fromCharCodes(keyBytes);
  }
  
  List<int> _keyStringToBytes(String keyString) {
    return keyString.codeUnits;
  }
  
  Future<HiveAesCipher> getHiveCipher() async {
    try {
      final key = await getEncryptionKey();
      return HiveAesCipher(key);
    } catch (e) {
      debugPrint('Error creating Hive cipher: $e');
      rethrow;
    }
  }
  
  Future<bool> testEncryption() async {
    try {
      final cipher = await getHiveCipher();
      debugPrint('Encryption cipher created successfully');
      
      final testBox = await Hive.openBox(
        'encryption_test',
        encryptionCipher: cipher,
      );
      
      await testBox.put('test_key', 'test_value');
      
      final value = testBox.get('test_key');
      
      await testBox.deleteFromDisk();
      
      final success = value == 'test_value';
      debugPrint(success ? 'Encryption test passed' : 'Encryption test failed');
      
      return success;
    } catch (e) {
      debugPrint('Encryption test failed: $e');
      return false;
    }
  }
  
  Future<void> clearKeys() async {
    try {
      await _secureStorage.delete(key: _encryptionKeyName);
      debugPrint('Encryption keys cleared');
    } catch (e) {
      debugPrint('Error clearing keys: $e');
    }
  }
}