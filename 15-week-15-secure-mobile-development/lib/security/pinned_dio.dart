import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import 'app_config.dart';

/// Membangun instance [Dio] dengan certificate pinning berbasis [SecurityContext].
///
/// Catatan operasional: siapkan backup pin & rencana rotasi sertifikat sebelum
/// masa berlaku CA/sertifikat berakhir agar aplikasi tidak gagal terkoneksi.
Dio buildPinnedDio(List<int> pinnedCaBytes, {String? baseUrl}) {
  if (pinnedCaBytes.isEmpty) {
    throw ArgumentError('pinnedCaBytes tidak boleh kosong.');
  }

  if (baseUrl != null) {
    AppConfig.validateHttpsEndpoint(baseUrl);
  }

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl ?? defaultApiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      final context = SecurityContext(withTrustedRoots: false)
        ..setTrustedCertificatesBytes(pinnedCaBytes);
      final client = HttpClient(context: context);
      client.badCertificateCallback = (_, _, _) => false;
      return client;
    },
  );

  return dio;
}
