import '../models/models.dart';

abstract class DiaryToonApiClient {
  Future<AuthSession> login({
    required String provider,
    String? email,
    String? password,
    String? socialToken,
  });

  Future<DiaryEntry> createDiary({
    required String content,
    required int photoCount,
  });

  Future<void> requestToonGeneration({required String type});

  Future<void> submitToonReview({
    required String toonId,
    required String feedback,
  });

  Future<List<ToonCard>> listToons({required String sort});

  Future<ShareAsset> createShare({required String toonId});
}
