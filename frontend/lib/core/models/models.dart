class AuthSession {
  const AuthSession({required this.userId, required this.accessToken});

  final String userId;
  final String accessToken;
}

class DiaryEntry {
  const DiaryEntry({required this.id, required this.content, required this.photoCount});

  final String id;
  final String content;
  final int photoCount;
}

class ToonCard {
  const ToonCard({required this.id, required this.title, required this.createdAtLabel});

  final String id;
  final String title;
  final String createdAtLabel;
}

class ShareAsset {
  const ShareAsset({required this.coverUrl, required this.deepLink});

  final String coverUrl;
  final String deepLink;
}
