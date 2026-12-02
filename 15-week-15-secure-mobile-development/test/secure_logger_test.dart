import 'package:flutter_test/flutter_test.dart';
import 'package:secure_mobile_lab/security/secure_logger.dart';

void main() {
  test('redactSensitive menyamarkan Bearer, JWT, secret, dan email', () {
    const raw =
        'Authorization: Bearer tok_12345 api_key=sk_999 password=rahasia '
        'email=admin@polinema.ac.id';
    final clean = SecureLogger.redactSensitive(raw);

    expect(clean, isNot(contains('tok_12345')));
    expect(clean, isNot(contains('sk_999')));
    expect(clean, isNot(contains('rahasia')));
    expect(clean, isNot(contains('admin@polinema.ac.id')));
    expect(clean, contains('Bearer [REDACTED_TOKEN]'));
    expect(clean, contains('[REDACTED_EMAIL]'));
  });
}
