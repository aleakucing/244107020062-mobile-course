class AppVersionInfo {
  const AppVersionInfo({
    required this.major,
    required this.minor,
    required this.patch,
    required this.buildNumber,
  });

  static const AppVersionInfo current = AppVersionInfo(
    major: 1,
    minor: 0,
    patch: 0,
    buildNumber: 1,
  );

  final int major;
  final int minor;
  final int patch;
  final int buildNumber;

  String get versionName => '$major.$minor.$patch';
  String get fullVersion => '$versionName+$buildNumber';
  String get gitTag => 'v$versionName';

  AppVersionInfo nextPatch() => AppVersionInfo(
    major: major,
    minor: minor,
    patch: patch + 1,
    buildNumber: buildNumber + 1,
  );

  AppVersionInfo nextMinor() => AppVersionInfo(
    major: major,
    minor: minor + 1,
    patch: 0,
    buildNumber: buildNumber + 1,
  );

  static AppVersionInfo parsePubspecVersion(String raw) {
    final trimmed = raw.trim();
    final match = RegExp(r'^(\d+)\.(\d+)\.(\d+)\+(\d+)$').firstMatch(trimmed);
    if (match == null) {
      throw FormatException(
        'Format versi tidak valid: "$raw". Gunakan format major.minor.patch+build.',
      );
    }

    final major = int.parse(match.group(1)!);
    final minor = int.parse(match.group(2)!);
    final patch = int.parse(match.group(3)!);
    final buildNumber = int.parse(match.group(4)!);

    if (buildNumber <= 0) {
      throw const FormatException('Build number harus lebih besar dari 0.');
    }

    return AppVersionInfo(
      major: major,
      minor: minor,
      patch: patch,
      buildNumber: buildNumber,
    );
  }
}
