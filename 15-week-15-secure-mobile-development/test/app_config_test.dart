import 'package:flutter_test/flutter_test.dart';
import 'package:secure_mobile_lab/security/app_config.dart';

void main() {
  test('menerima endpoint HTTPS yang valid', () {
    final uri = AppConfig.validateHttpsEndpoint(
      'https://staging.example.ac.id',
    );
    expect(uri.scheme, 'https');
    expect(uri.host, 'staging.example.ac.id');
  });

  test('menolak endpoint HTTP cleartext', () {
    expect(
      () => AppConfig.validateHttpsEndpoint('http://staging.example.ac.id'),
      throwsArgumentError,
    );
  });

  test('menolak endpoint kosong atau berisi kredensial', () {
    expect(() => AppConfig.validateHttpsEndpoint(''), throwsArgumentError);
    expect(
      () => AppConfig.validateHttpsEndpoint('https://user:pass@example.ac.id'),
      throwsArgumentError,
    );
  });
}
