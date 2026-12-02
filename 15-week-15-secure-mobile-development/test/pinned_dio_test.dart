import 'package:dio/io.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:secure_mobile_lab/security/pinned_dio.dart';

void main() {
  test('buildPinnedDio menolak pinnedCaBytes kosong', () {
    expect(() => buildPinnedDio(const []), throwsArgumentError);
  });

  test('buildPinnedDio menolak baseUrl non-HTTPS', () {
    expect(
      () => buildPinnedDio([1, 2, 3], baseUrl: 'http://insecure.example.ac.id'),
      throwsArgumentError,
    );
  });

  test('buildPinnedDio mengonfigurasi IOHttpClientAdapter untuk HTTPS', () {
    final dio = buildPinnedDio([
      1,
      2,
      3,
    ], baseUrl: 'https://staging.example.ac.id');
    expect(dio.httpClientAdapter, isA<IOHttpClientAdapter>());
    expect(dio.options.baseUrl, 'https://staging.example.ac.id');
  });
}
