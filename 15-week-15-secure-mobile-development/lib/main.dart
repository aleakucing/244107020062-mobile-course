import 'package:flutter/material.dart';

import 'security/app_config.dart';
import 'security/auth_session_manager.dart';
import 'security/token_store.dart';

void main() {
  runApp(const SecureMobileLabApp());
}

class SecureMobileLabApp extends StatefulWidget {
  const SecureMobileLabApp({super.key, this.tokenStore});

  final TokenStore? tokenStore;

  @override
  State<SecureMobileLabApp> createState() => _SecureMobileLabAppState();
}

class _SecureMobileLabAppState extends State<SecureMobileLabApp> {
  late final AuthSessionManager _sessionManager;
  late final AppConfig _config;
  String _tokenPreview = 'Belum login';
  String _statusMessage = 'Siap menguji alur sesi aman.';
  int _rotationCount = 0;

  @override
  void initState() {
    super.initState();
    _config = AppConfig.fromEnvironment();
    _sessionManager = AuthSessionManager(
      tokenStore: widget.tokenStore ?? InMemoryPreviewTokenStore(),
      onRefresh: (refreshToken) async {
        _rotationCount += 1;
        return (
          access: 'rotated_access_$_rotationCount',
          refresh: 'rotated_refresh_$_rotationCount',
        );
      },
    );
  }

  Future<void> _refreshPreview(String message) async {
    final preview = await _sessionManager.maskedAccessPreview();
    if (!mounted) {
      return;
    }
    setState(() {
      _tokenPreview = preview;
      _statusMessage = message;
    });
  }

  Future<void> _simulateLogin() async {
    await _sessionManager.login(
      accessToken: 'demo_access_token_do_not_expose',
      refreshToken: 'demo_refresh_token_do_not_expose',
    );
    await _refreshPreview('Login berhasil. Token disimpan via TokenStore.');
  }

  Future<void> _simulateRefresh401() async {
    final outcome = await _sessionManager.handleAuthorizedResponse(401);
    final message = switch (outcome) {
      RequestOutcome.refreshedAndAuthorized =>
        'Respons 401 ditangani: token berhasil dirotasi.',
      RequestOutcome.sessionExpiredCleared =>
        'Sesi kedaluwarsa dan token lokal telah dibersihkan.',
      _ => 'Silakan login terlebih dahulu sebelum menguji refresh.',
    };
    await _refreshPreview(message);
  }

  Future<void> _simulateForbidden403() async {
    final outcome = await _sessionManager.handleAuthorizedResponse(403);
    final message = outcome == RequestOutcome.forbidden
        ? 'Akses ditolak. Anda tidak memiliki izin untuk sumber daya ini.'
        : 'Silakan login terlebih dahulu.';
    await _refreshPreview(message);
  }

  Future<void> _simulateLogout() async {
    await _sessionManager.logout();
    await _refreshPreview('Logout selesai. Token lokal dihapus.');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure Mobile Development Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4A148C)),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Secure Mobile Development Lab')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Konfigurasi Publik (HTTPS Wajib)',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text('API_BASE_URL: ${_config.apiBaseUrl}'),
                    const SizedBox(height: 4),
                    const Text(
                      'Catatan: --dart-define hanya untuk konfigurasi publik, '
                      'bukan secret.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Status Sesi & Token',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text('Preview Token: $_tokenPreview'),
                    const SizedBox(height: 4),
                    Text('Status: $_statusMessage'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton(
                  onPressed: _simulateLogin,
                  child: const Text('Login Demo'),
                ),
                OutlinedButton(
                  onPressed: _simulateRefresh401,
                  child: const Text('Simulasi 401 Refresh'),
                ),
                OutlinedButton(
                  onPressed: _simulateForbidden403,
                  child: const Text('Simulasi 403 Ditolak'),
                ),
                TextButton(
                  onPressed: _simulateLogout,
                  child: const Text('Logout'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
