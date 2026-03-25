import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/post_model.dart';

class MockFeedService {
  // Simüle edilmiş bir gRPC Unary isteği
  static Future<List<PostModel>> fetchNeuralFeed(String cursor) async {
    await Future.delayed(const Duration(milliseconds: 300)); // Network delay

    return [
      const PostModel(
        id: '1',
        authorName: '@neural.art',
        authorAvatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200',
        mediaUrl: 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?auto=format&fit=crop&q=80&w=800',
        caption: 'OLED siyahının limitlerinde geziniyoruz. ✨ #antigravity',
        isLiked: false,
        likesCount: 1240,
      ),
      const PostModel(
        id: '2',
        authorName: '@deep.space',
        authorAvatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&q=80&w=200',
        mediaUrl: 'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&q=80&w=800',
        caption: 'Kayıpsız medya kalitesi (Lossless Studio) test ediliyor. 🌌',
        isLiked: true,
        likesCount: 890,
      ),
      const PostModel(
        id: '3',
        authorName: '@zero.g',
        authorAvatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&q=80&w=200',
        mediaUrl: 'https://images.unsplash.com/photo-1550684848-fac1c5b4e853?auto=format&fit=crop&q=80&w=800',
        caption: 'Sürtünmesiz etkileşimler ve Spring Physics.',
        isLiked: false,
        likesCount: 342,
      ),
    ];
  }

  // Medya içeriklerini RAM'e önceden yükleme (Pre-fetch)
  static void prefetchMedia(BuildContext context, List<PostModel> posts) {
    for (var post in posts) {
      precacheImage(CachedNetworkImageProvider(post.mediaUrl), context);
      precacheImage(CachedNetworkImageProvider(post.authorAvatarUrl), context);
    }
  }
}
