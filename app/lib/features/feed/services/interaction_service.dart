import 'dart:math';

class InteractionService {
  /// Firebase Firestore 'Optimistic UI' test mekanizması.
  /// Graceful Degradation'ı deneyimlemek için rastgele hata fırlatan mock servis.
  static Future<void> toggleLike(String postId, bool isLiked) async {
    // Global ağ gecikmesi
    await Future.delayed(const Duration(milliseconds: 600));

    // %15 İhtimalle bağlantı hatası ver.
    if (Random().nextInt(100) < 15) {
      throw Exception("Bağlantı zaman aşımına uğradı. Sunucu reddetti.");
    }
  }
}
