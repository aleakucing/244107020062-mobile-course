import 'package:flutter_test/flutter_test.dart';
import 'package:secure_mobile_lab/security/auth_session_manager.dart';

import 'fake_token_store.dart';

void main() {
  test('logout memanggil revoke dan menghapus token lokal', () async {
    final store = FakeTokenStore();
    String? revokedToken;
    final manager = AuthSessionManager(
      tokenStore: store,
      onRevoke: (token) async => revokedToken = token,
    );

    await manager.login(accessToken: 'acc-secret-value', refreshToken: 'ref-1');
    await manager.logout();

    expect(revokedToken, 'ref-1');
    expect(await store.readAccess(), isNull);
    expect(await store.readRefresh(), isNull);
  });

  test('401 dengan refresh sukses merotasi token', () async {
    final store = FakeTokenStore();
    final manager = AuthSessionManager(
      tokenStore: store,
      onRefresh: (_) async => (access: 'acc-new', refresh: 'ref-new'),
    );

    await manager.login(accessToken: 'acc-old', refreshToken: 'ref-old');
    final outcome = await manager.handleAuthorizedResponse(401);

    expect(outcome, RequestOutcome.refreshedAndAuthorized);
    expect(await store.readAccess(), 'acc-new');
    expect(await store.readRefresh(), 'ref-new');
  });

  test('401 dengan refresh gagal membersihkan sesi lokal', () async {
    final store = FakeTokenStore();
    final manager = AuthSessionManager(
      tokenStore: store,
      onRefresh: (_) async => null,
    );

    await manager.login(accessToken: 'acc-old', refreshToken: 'ref-old');
    final outcome = await manager.handleAuthorizedResponse(401);

    expect(outcome, RequestOutcome.sessionExpiredCleared);
    expect(await store.readAccess(), isNull);
    expect(await store.readRefresh(), isNull);
  });

  test('403 mengembalikan forbidden dan maskedAccessPreview tidak membocorkan token penuh', () async {
    final store = FakeTokenStore();
    final manager = AuthSessionManager(tokenStore: store);

    await manager.login(
      accessToken: 'super_secret_access_token_999',
      refreshToken: 'ref-1',
    );
    final outcome = await manager.handleAuthorizedResponse(403);
    final preview = await manager.maskedAccessPreview();

    expect(outcome, RequestOutcome.forbidden);
    expect(preview, isNot(contains('super_secret_access_token_999')));
    expect(preview, contains('[TERSAMARKAN]'));
  });
}
