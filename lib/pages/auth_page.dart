import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cyber_shield/provider/auth_provider.dart';

class AuthPage extends StatefulWidget {
  final VoidCallback onAuthenticated;

  const AuthPage({
    super.key,
    required this.onAuthenticated,
  });

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final List<String> _enteredPin = [];
  final int _pinLength = 4;
  bool _isPinVisible = false;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF12121F),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Lock Icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF00D4FF),
                        Color(0xFF9D4EDD),
                      ],
                    ),
                    border: Border.all(
                      color: const Color(0xFF00D4FF),
                      width: 3,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFF00D4FF),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.lock_outline,
                    size: 60,
                    color: Color(0xFFE0E0FF),
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  'ENTER PIN',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF00D4FF),
                    fontFamily: 'monospace',
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Enter your 4-digit PIN to access the vault',
                  style: TextStyle(
                    color: Color(0xFFA0A0C0),
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                // 🔴 PIN DOTS ONLY (BOX REMOVED)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pinLength, (index) {
                    final hasDigit = index < _enteredPin.length;
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: hasDigit
                            ? (_isPinVisible
                                ? const Color(0xFF00D4FF)
                                : const Color(0xFFE0E0FF))
                            : Colors.transparent,
                        border: Border.all(
                          color: const Color(0xFFA0A0C0),
                          width: 1.5,
                        ),
                      ),
                      child: hasDigit && _isPinVisible
                          ? Center(
                              child: Text(
                                _enteredPin[index],
                                style: const TextStyle(
                                  color: Color(0xFF0A0A0F),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : null,
                    );
                  }),
                ),

                const SizedBox(height: 10),

                // Show / Hide PIN
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isPinVisible
                          ? Icons.visibility_off
                          : Icons.visibility,
                      size: 16,
                      color: const Color(0xFFA0A0C0),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        setState(() => _isPinVisible = !_isPinVisible);
                      },
                      child: Text(
                        _isPinVisible ? 'Hide PIN' : 'Show PIN',
                        style: const TextStyle(
                          color: Color(0xFFA0A0C0),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),

                if (authProvider.errorMessage != null) ...[
                  const SizedBox(height: 20),
                  Text(
                    authProvider.errorMessage!,
                    style: const TextStyle(
                      color: Color(0xFFFF375F),
                      fontSize: 12,
                    ),
                  ),
                ],

                if (authProvider.isLockedOut) ...[
                  const SizedBox(height: 15),
                  const Text(
                    'Too many failed attempts. Please wait 1 minute.',
                    style: TextStyle(
                      color: Color(0xFFFFD166),
                      fontSize: 12,
                    ),
                  ),
                ],

                const SizedBox(height: 40),

                // 🔢 KEYPAD (SMALLER NUMBERS)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 1.4,
                  ),
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    if (index == 9) {
                      return const SizedBox.shrink();
                    } else if (index == 10) {
                      return _buildKeypadButton('0', onPressed: _addDigit);
                    } else if (index == 11) {
                      return _buildKeypadButton(
                        Icons.backspace_outlined,
                        isIcon: true,
                        onPressed: _removeDigit,
                        color: const Color(0xFFFF375F),
                      );
                    } else {
                      return _buildKeypadButton(
                        (index + 1).toString(),
                        onPressed: _addDigit,
                      );
                    }
                  },
                ),

                const SizedBox(height: 30),

                if (authProvider.isLoading)
                  _buildLoadingIndicator()
                else
                  _buildActionButtons(authProvider),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKeypadButton(
    dynamic content, {
    bool isIcon = false,
    required Function(String) onPressed,
    Color? color,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onPressed(isIcon ? '' : content.toString()),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A2E),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFF00D4FF)),
          ),
          child: Center(
            child: isIcon
                ? Icon(
                    content as IconData,
                    color: color ?? const Color(0xFFE0E0FF),
                    size: 22,
                  )
                : Text(
                    content,
                    style: TextStyle(
                      color: color ?? const Color(0xFFE0E0FF),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return const CircularProgressIndicator(
      strokeWidth: 2,
      color: Color(0xFF00D4FF),
    );
  }

  Widget _buildActionButtons(AuthProvider authProvider) {
    return Column(
      children: [
        if (_enteredPin.isNotEmpty)
          ElevatedButton(
            onPressed: _submitPin,
            child: const Text('UNLOCK VAULT'),
          ),
        if (_enteredPin.isNotEmpty)
          TextButton(
            onPressed: _clearPin,
            child: const Text('Clear'),
          ),
      ],
    );
  }

  void _addDigit(String digit) {
    if (_enteredPin.length < _pinLength) {
      setState(() => _enteredPin.add(digit));
      if (_enteredPin.length == _pinLength) {
        Future.delayed(const Duration(milliseconds: 300), _submitPin);
      }
    }
  }

  void _removeDigit(String _) {
    if (_enteredPin.isNotEmpty) {
      setState(() => _enteredPin.removeLast());
    }
  }

  void _clearPin() {
    setState(() => _enteredPin.clear());
  }

  Future<void> _submitPin() async {
    if (_enteredPin.length != _pinLength) return;
    final pin = _enteredPin.join();
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final success = await authProvider.authenticate(pin);
    if (success && mounted) {
      widget.onAuthenticated();
    }
  }
}