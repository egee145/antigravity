class PostModel {
  final String id;
  final String authorName;
  final String authorAvatarUrl;
  final String mediaUrl;
  final String caption;
  final bool isLiked;
  final int likesCount;

  const PostModel({
    required this.id,
    required this.authorName,
    required this.authorAvatarUrl,
    required this.mediaUrl,
    required this.caption,
    this.isLiked = false,
    this.likesCount = 0,
  });
}
