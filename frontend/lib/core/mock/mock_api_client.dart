import '../contracts/api_client.dart';
import '../models/models.dart';

class MockDiaryToonApiClient implements DiaryToonApiClient {
  @override
  Future<AuthSession> login({
    required String provider,
    String? email,
    String? password,
    String? socialToken,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return const AuthSession(userId: 'mock-user-1', accessToken: 'mock-token');
  }

  @override
  Future<DiaryEntry> createDiary({required String content, required int photoCount}) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return DiaryEntry(id: 'diary-1', content: content, photoCount: photoCount);
  }

  @override
  Future<void> requestToonGeneration({required String type}) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
  }

  @override
  Future<void> submitToonReview({required String toonId, required String feedback}) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
  }

  @override
  Future<List<ToonCard>> listToons({required String sort}) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const [
      ToonCard(id: 'toon-1', title: '이번 주의 기록', createdAtLabel: '2026-02-16'),
      ToonCard(id: 'toon-2', title: '1월 회고', createdAtLabel: '2026-02-01'),
    ];
  }

  @override
  Future<ShareAsset> createShare({required String toonId}) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return const ShareAsset(
      coverUrl: 'https://example.com/mock-cover.png',
      deepLink: 'diarytoon://toons/mock',
    );
  }
}
