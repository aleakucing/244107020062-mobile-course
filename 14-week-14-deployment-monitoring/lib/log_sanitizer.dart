class LogSanitizer {
  const LogSanitizer._();

  static final RegExp _emailPattern = RegExp(
    r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}',
  );

  static final RegExp _bearerPattern = RegExp(
    r'Bearer\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );

  static final RegExp _jwtPattern = RegExp(
    r'\beyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\b',
  );

  static final RegExp _secretKeyValuePattern = RegExp(
    r'\b(api[_-]?key|token|access[_-]?token|refresh[_-]?token|password|passwd|secret)\s*([=:])\s*([^\s&;,]+)',
    caseSensitive: false,
  );

  static final RegExp _phonePattern = RegExp(
    r'(?<!\w)(?:\+62|08)[0-9\- ]{7,14}\b',
  );

  static const Set<String> _blockedKeys = {
    'email',
    'password',
    'passwd',
    'token',
    'access_token',
    'refresh_token',
    'authorization',
    'user_id',
    'userid',
    'phone',
    'secret',
    'api_key',
    'apikey',
  };

  static String sanitize(String input) {
    var result = input;
    result = result.replaceAll(_bearerPattern, 'Bearer [REDACTED_TOKEN]');
    result = result.replaceAll(_jwtPattern, '[REDACTED_JWT]');
    result = result.replaceAllMapped(
      _secretKeyValuePattern,
      (match) => '${match.group(1)}${match.group(2)}[REDACTED]',
    );
    result = result.replaceAll(_emailPattern, '[REDACTED_EMAIL]');
    result = result.replaceAll(_phonePattern, '[REDACTED_PHONE]');
    return result;
  }

  static Map<String, Object> sanitizeParameters(Map<String, Object?> raw) {
    final sanitized = <String, Object>{};
    for (final entry in raw.entries) {
      final normalizedKey = entry.key.trim().toLowerCase();
      if (_blockedKeys.contains(normalizedKey)) {
        continue;
      }
      final value = entry.value;
      if (value == null) {
        continue;
      }
      if (value is String) {
        sanitized[entry.key] = sanitize(value);
      } else {
        sanitized[entry.key] = value;
      }
    }
    return sanitized;
  }
}
