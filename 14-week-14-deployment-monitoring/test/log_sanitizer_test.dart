import 'package:deployment_monitoring_lab/log_sanitizer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LogSanitizer.sanitize', () {
    test('menyamarkan email, Bearer token, JWT, dan secret key-value', () {
      const raw =
          'User user@polinema.ac.id failed with Authorization: Bearer abc.def.ghi '
          'api_key=sk_test_12345 password=rahasia phone=+6281234567890';
      final clean = LogSanitizer.sanitize(raw);

      expect(clean, isNot(contains('user@polinema.ac.id')));
      expect(clean, isNot(contains('abc.def.ghi')));
      expect(clean, isNot(contains('sk_test_12345')));
      expect(clean, isNot(contains('rahasia')));
      expect(clean, isNot(contains('+6281234567890')));
      expect(clean, contains('[REDACTED_EMAIL]'));
      expect(clean, contains('Bearer [REDACTED_TOKEN]'));
      expect(clean, contains('api_key=[REDACTED]'));
      expect(clean, contains('password=[REDACTED]'));
      expect(clean, contains('[REDACTED_PHONE]'));
    });

    test('menyamarkan JWT berdiri sendiri', () {
      const raw = 'token=eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxMjMifQ.sig123';
      final clean = LogSanitizer.sanitize(raw);
      expect(clean, isNot(contains('eyJhbGciOiJIUzI1NiJ9')));
      expect(clean, contains('[REDACTED'));
    });
  });

  group('LogSanitizer.sanitizeParameters', () {
    test('menghapus key sensitif dan menyamarkan nilai string tersisa', () {
      final cleaned = LogSanitizer.sanitizeParameters({
        'screen_name': 'home',
        'email': 'student@polinema.ac.id',
        'token': 'secret-token',
        'user_id': '244107020062',
        'note': 'Kontak admin@polinema.ac.id',
        'retry_count': 2,
      });

      expect(cleaned.containsKey('email'), isFalse);
      expect(cleaned.containsKey('token'), isFalse);
      expect(cleaned.containsKey('user_id'), isFalse);
      expect(cleaned['screen_name'], 'home');
      expect(cleaned['note'], 'Kontak [REDACTED_EMAIL]');
      expect(cleaned['retry_count'], 2);
    });
  });
}
