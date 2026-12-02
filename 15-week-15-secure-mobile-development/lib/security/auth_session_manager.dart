import 'secure_logger.dart';
import 'token_store.dart';

enum RequestOutcome {
  authorized,
  refreshedAndAuthorized,
  sessionExpiredCleared,
  forbidden,
  unauthenticated,
}

typedef RefreshTokenCallback =
    Future<({String access, String refresh})?> Function(String refreshToken);
typedef RevokeSessionCallback = Future<void> Function(String? refreshToken);

class AuthSessionManager {
  AuthSessionManager({required this.tokenStore, this.onRefresh, this.onRevoke});

  final TokenStore tokenStore;
  final RefreshTokenCallback? onRefresh;
  final RevokeSessionCallback? onRevoke;

  Future<void> login({
    required String accessToken,
    required String refreshToken,
  }) async {
    await tokenStore.save(accessToken, refreshToken);
    SecureLogger.logDebugEvent('Sesi login tersimpan secara aman.');
  }

  Future<RequestOutcome> handleAuthorizedResponse(int statusCode) async {
    final access = await tokenStore.readAccess();
    if (access == null || access.isEmpty) {
      return RequestOutcome.unauthenticated;
    }

    if (statusCode == 200) {
      return RequestOutcome.authorized;
    }

    if (statusCode == 403) {
      SecureLogger.logDebugEvent('Akses ditolak (403) oleh otorisasi server.');
      return RequestOutcome.forbidden;
    }

    if (statusCode == 401) {
      final refresh = await tokenStore.readRefresh();
      if (refresh != null && onRefresh != null) {
        final rotated = await onRefresh!(refresh);
        if (rotated != null) {
          await tokenStore.save(rotated.access, rotated.refresh);
          SecureLogger.logDebugEvent('Token berhasil dirotasi setelah 401.');
          return RequestOutcome.refreshedAndAuthorized;
        }
      }

      await logout();
      return RequestOutcome.sessionExpiredCleared;
    }

    return RequestOutcome.unauthenticated;
  }

  Future<void> logout() async {
    final refresh = await tokenStore.readRefresh();
    if (onRevoke != null) {
      await onRevoke!(refresh);
    }
    await tokenStore.clear();
    SecureLogger.logDebugEvent('Sesi dicabut dan token lokal dihapus.');
  }

  Future<String> maskedAccessPreview() async {
    final access = await tokenStore.readAccess();
    if (access == null || access.isEmpty) {
      return 'Belum login';
    }
    final prefixLength = access.length >= 6 ? 6 : 2;
    return '${access.substring(0, prefixLength)}...[TERSAMARKAN]';
  }
}
