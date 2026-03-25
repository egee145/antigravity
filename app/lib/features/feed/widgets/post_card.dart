import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/interaction_service.dart';
import '../../../theme/antigravity_theme.dart';

class PostCard extends StatefulWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late bool _isLiked;
  late int _likesCount;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.post.isLiked;
    _likesCount = widget.post.likesCount;
  }

  void _handleLike() async {
    final bool previousState = _isLiked;
    
    // 1. Optimistic UI: UI'ı anında güncelliyoruz. "Zero-Wait"
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });

    try {
      // 2. Arka plan Firestore simülatörü
      await InteractionService.toggleLike(widget.post.id, _isLiked);
    } catch (e) {
      if (!mounted) return;
      
      // 3. Graceful Degradation: Hata olursa kullanıcıyı darlamadan state'i sessizce eski haline döndür
      setState(() {
        _isLiked = previousState;
        _likesCount += _isLiked ? 1 : -1;
      });

      // Ve çok minimalist bir uyarı ver
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            "Sinyal koptu, beğeniniz kaydedilemedi.", 
            style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w400)
          ),
          backgroundColor: const Color(0xFF222222), // Koyu OLED Gri
          behavior: SnackBarBehavior.floating,
          elevation: 0,
          margin: const EdgeInsets.all(24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          duration: const Duration(seconds: 2),
        )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scrollableState = Scrollable.of(context);
    final height = MediaQuery.of(context).size.height * 0.85;

    return Container(
      height: height,
      margin: const EdgeInsets.only(bottom: 2), 
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(
        color: AntigravityTheme.surface,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: widget.post.mediaUrl,
            fit: BoxFit.cover,
            fadeInDuration: const Duration(milliseconds: 300),
            placeholder: (context, url) => Container(color: AntigravityTheme.surface),
          ),
          
          const DecoratedBox(
             decoration: BoxDecoration(
               gradient: LinearGradient(
                 colors: [Colors.black54, Colors.transparent, Colors.black87],
                 begin: Alignment.topCenter,
                 end: Alignment.bottomCenter,
                 stops: [0.0, 0.4, 1.0],
               )
             ),
          ),

          AnimatedBuilder(
            animation: scrollableState.position,
            builder: (context, child) {
              final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
              if (renderBox == null || !renderBox.hasSize) return child!;
              final position = renderBox.localToGlobal(Offset.zero).dy;
              final parallaxOffset = position * -0.15; 
              return Transform.translate(
                offset: Offset(0, parallaxOffset),
                child: child,
              );
            },
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.transparent,
                        backgroundImage: CachedNetworkImageProvider(widget.post.authorAvatarUrl),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        widget.post.authorName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600, 
                          fontSize: 16,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.verified, size: 16, color: AntigravityTheme.accent),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                     widget.post.caption,
                     style: const TextStyle(
                       color: Colors.white,
                       fontWeight: FontWeight.w300, 
                       fontSize: 15, 
                       height: 1.4,
                     ),
                     maxLines: 3,
                     overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: _handleLike,
                            behavior: HitTestBehavior.opaque,
                            // Mikro-animasyonlu Switcher
                            child: Row(
                              children: [
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  transitionBuilder: (Widget child, Animation<double> animation) {
                                    return ScaleTransition(
                                      scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                                        CurvedAnimation(parent: animation, curve: Curves.elasticOut), // Spring bounce
                                      ),
                                      child: child,
                                    );
                                  },
                                  child: Icon(
                                    _isLiked ? Icons.favorite : Icons.favorite_border,
                                    key: ValueKey<bool>(_isLiked),
                                    size: 28,
                                    color: _isLiked ? Colors.redAccent : Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _likesCount.toString(),
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          const Icon(Icons.chat_bubble_outline, size: 28, color: Colors.white),
                          const SizedBox(width: 24),
                          const Icon(Icons.send_outlined, size: 28, color: Colors.white),
                        ],
                      ),
                      const Icon(Icons.bookmark_border, size: 28, color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
