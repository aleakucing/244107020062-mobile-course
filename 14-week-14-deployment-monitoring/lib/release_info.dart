class ReleaseInfo {
  const ReleaseInfo({
    required this.versionName,
    required this.buildNumber,
    required this.commitRef,
    required this.track,
    required this.distributionChannel,
  });

  final String versionName;
  final int buildNumber;
  final String commitRef;
  final String track;
  final String distributionChannel;

  String get fullVersion => '$versionName+$buildNumber';
}

const String _buildCommitRef = String.fromEnvironment(
  'COMMIT_REF',
  defaultValue: 'local-dev',
);

const ReleaseInfo currentBetaRelease = ReleaseInfo(
  versionName: '1.0.0',
  buildNumber: 2,
  commitRef: _buildCommitRef,
  track: 'Internal Testing (Beta)',
  distributionChannel:
      'Google Play Internal Testing / Firebase App Distribution',
);
