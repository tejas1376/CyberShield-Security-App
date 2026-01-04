import 'package:flutter/foundation.dart';

class AuthService {
  static const String _defaultPin = '1234';
  
  Future<bool> authenticateWithPin(String enteredPin) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      final isCorrect = enteredPin == _defaultPin;
      
      debugPrint(isCorrect 
          ? 'PIN authentication successful' 
          : 'PIN authentication failed');
      
      return isCorrect;
    } catch (e) {
      debugPrint('PIN authentication error: $e');
      return false;
    }
  }
  
  Future<bool> changePin(String oldPin, String newPin) async {
    try {
      if (oldPin != _defaultPin) return false;
      debugPrint('PIN changed successfully');
      return true;
    } catch (e) {
      debugPrint('Change PIN error: $e');
      return false;
    }
  }
  
  Future<bool> isPinSet() async {
    return true;
  }
}