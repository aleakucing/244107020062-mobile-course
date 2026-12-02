import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

class SecureLogger {
  const SecureLogger._();

  static final RegExp _bearerPattern = RegExp(
    r'Bearer\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );

  static final RegExp _jwtPattern = RegExp(
    r'\beyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\b',
  );

  static final RegExp _keyValueSecretPattern = RegExp(
    r'\b(api[_-]?key|access[_-]?token|refresh[_-]?token|token|password|secret)\s*([=:])\s*([^\s&;,]+)',
    caseSensitive: false,
  );

  static final RegExp _emailPattern = RegExp(
    r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}',
  );

  static String redactSensitive(String message) {
    var result = message;
    result = result.replaceAll(_bearerPattern, 'Bearer [REDACTED_TOKEN]');
    result = result.replaceAll(_jwtPattern, '[REDACTED_JWT]');
    result = result.replaceAllMapped(
      _keyValueSecretPattern,
      (match) => '${match.group(1)}${match.group(2)}[REDACTED]',
    );
    result = result.replaceAll(_emailPattern, '[REDACTED_EMAIL]');
    return result;
  }

  static void logDebugEvent(String event) {
    if (!kDebugMode) {
      return;
    }
    developer.log(redactSensitive(event), name: 'secure_mobile_lab');
  }
}
