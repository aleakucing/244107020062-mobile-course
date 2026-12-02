/// Konfigurasi publik non-rahasia melalui `--dart-define`.
/// PENTING: `--dart-define` BUKAN tempat menyimpan secret atau API key privat
/// karena nilainya tetap dapat diekstrak dari binary aplikasi client.
const String defaultApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://staging.example.ac.id',
);

class AppConfig {
  const AppConfig({required this.apiBaseUrl});

  final String apiBaseUrl;

  static AppConfig fromEnvironment() {
    validateHttpsEndpoint(defaultApiBaseUrl);
    return const AppConfig(apiBaseUrl: defaultApiBaseUrl);
  }

  static Uri validateHttpsEndpoint(String rawUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('URL endpoint tidak boleh kosong.');
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      throw ArgumentError('URL endpoint tidak valid: "$rawUrl".');
    }

    if (uri.scheme.toLowerCase() != 'https') {
      throw ArgumentError(
        'Endpoint wajib menggunakan HTTPS untuk mencegah cleartext traffic.',
      );
    }

    if (uri.userInfo.isNotEmpty) {
      throw ArgumentError(
        'Endpoint tidak boleh memuat kredensial (user:pass@host).',
      );
    }

    return uri;
  }
}
