import 'dart:async';
import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/mock_feed_service.dart';
import '../widgets/post_card.dart';
import '../../../theme/antigravity_theme.dart';
import '../../studio/services/media_service.dart';
import '../../studio/widgets/upload_progress_pill.dart';
import 'package:go_router/go_router.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<PostModel> _posts = [];
  bool _isLoading = true;
  
  // Yükleme animasyonu için State
  Stream<double>? _uploadStream;
  final MediaService _mediaService = MediaService();

  @override
  void initState() {
    super.initState();
    _loadFeed();
  }

  Future<void> _loadFeed() async {
    final newPosts = await MockFeedService.fetchNeuralFeed('0'); // Cursor = 0
    if (!mounted) return;

    // Zero-Wait Pre-fetch before showing on UI
    MockFeedService.prefetchMedia(context, newPosts);

    setState(() {
      _posts.addAll(newPosts);
      _isLoading = false;
    });
  }

  // Yeni Medya Yükleme Tetikleyicisi (Lossless Studio)
  Future<void> _startLosslessUpload() async {
    // 1. Dosya seçilmiş varsayarak ön analiz başlat (Edge AI)
    await _mediaService.analyzeMediaLossless("mock_image.jpg");
    
    // 2. Resumable Upload akışını başlat ve Dinle
    setState(() {
      _uploadStream = _mediaService
          .uploadToFirebaseResumable("mock_image.jpg")
          .map((event) => event.progress);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AntigravityTheme.background,
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AntigravityTheme.accent),
            strokeWidth: 2,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AntigravityTheme.background,
      body: Stack(
        children: [
          CustomPaint(
            painter: AntigravityBackgroundPainter(),
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  floating: true,
                  snap: true,
                  title: const Text(
                    'A N T I G R A V I T Y',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 4.0,
                    ),
                  ),
                  centerTitle: true,
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.add_box_outlined, color: Colors.white),
                      onPressed: _startLosslessUpload, // Yüklemeyi başlat
                    ),
                    IconButton(
                      icon: const Icon(Icons.send_outlined, color: Colors.white),
                      onPressed: () => context.push('/inbox'),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return PostCard(post: _posts[index]);
                    },
                    childCount: _posts.length,
                  ),
                ),
              ],
            ),
          ),
          
          // Lossless Studio Yükleme Animasyonu (Micro-interaction)
          SafeArea(
            child: UploadProgressPill(progressStream: _uploadStream),
          ),
        ],
      ),
    );
  }
}
