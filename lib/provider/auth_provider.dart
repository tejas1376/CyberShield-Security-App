import 'package:flutter/foundation.dart';
import 'package:cyber_shield/services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  bool _isAuthenticated = false;
  bool _isLocked = true;
  bool _isLoading = false;
  String? _errorMessage;
  int _failedAttempts = 0;
  
  int _autoLockMinutes = 0;
  DateTime? _lastUnlockTime;
  
  bool get isAuthenticated => _isAuthenticated;
  bool get isLocked => _isLocked;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get failedAttempts => _failedAttempts;
  int get autoLockMinutes => _autoLockMinutes;
  bool get isLockedOut => _failedAttempts >= 3;
  
  bool get isAutoLockExpired {
    if (_lastUnlockTime == null) return true;
    final minutesSinceUnlock = DateTime.now().difference(_lastUnlockTime!).inMinutes;
    return minutesSinceUnlock >= _autoLockMinutes;
  }
  
  Future<bool> authenticate(String pin) async {
    if (_isLoading || isLockedOut) return false;
    
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      debugPrint('Attempting PIN authentication...');
      
      final success = await _authService.authenticateWithPin(pin);
      
      if (success) {
        _isAuthenticated = true;
        _isLocked = false;
        _failedAttempts = 0;
        _lastUnlockTime = DateTime.now();
        debugPrint('PIN authentication successful');
      } else {
        _failedAttempts++;
        _errorMessage = 'Incorrect PIN. ${3 - _failedAttempts} attempts remaining.';
        
        if (isLockedOut) {
          _errorMessage = 'Too many failed attempts. Please wait 1 minute.';
          Future.delayed(const Duration(minutes: 1), () {
            _failedAttempts = 0;
            _errorMessage = null;
            notifyListeners();
          });
        }
        
        debugPrint('PIN authentication failed. Attempts: $_failedAttempts');
      }
      
      return success;
    } catch (e) {
      _errorMessage = 'Authentication error: $e';
      debugPrint('Authentication error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void lock() {
    _isAuthenticated = false;
    _isLocked = true;
    _lastUnlockTime = null;
    notifyListeners();
    debugPrint('Vault locked');
  }
  
  void unlockWithoutAuth() {
    _isAuthenticated = true;
    _isLocked = false;
    _failedAttempts = 0;
    _lastUnlockTime = DateTime.now();
    _errorMessage = 'Development mode: No authentication required';
    notifyListeners();
    debugPrint('Vault unlocked without authentication (dev mode)');
  }
  
  void updateAutoLockTime(int minutes) {
    _autoLockMinutes = minutes;
    notifyListeners();
    debugPrint('⏰ Auto-lock time updated to $minutes minutes');
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
  
  void reset() {
    _isAuthenticated = false;
    _isLocked = true;
    _isLoading = false;
    _errorMessage = null;
    _failedAttempts = 0;
    _lastUnlockTime = null;
    notifyListeners();
    debugPrint('Authentication state reset');
  }
  
  void checkAutoLock() {
    if (_isAuthenticated && isAutoLockExpired) {
      debugPrint('Auto-lock triggered after $_autoLockMinutes minutes');
      lock();
    }
  }
}