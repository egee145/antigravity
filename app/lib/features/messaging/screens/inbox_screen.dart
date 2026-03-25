import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/antigravity_theme.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AntigravityTheme.background,
      appBar: AppBar(
        backgroundColor: AntigravityTheme.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Direct Messages', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: Colors.white)),
        centerTitle: true,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          _buildChatTile(context, '1', '@neural.art', 'Lossless Studio arayüzü efsane olmuş! 🚀', '5m', true),
          _buildChatTile(context, '2', '@deep.space', 'Yeni filtreler ne zaman geliyor?', '2h', false),
        ],
      ),
    );
  }

  Widget _buildChatTile(BuildContext context, String chatId, String name, String lastMessage, String time, bool unread) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: Colors.white12,
        child: Text(name[1].toUpperCase(), style: const TextStyle(color: Colors.white)),
      ),
      title: Text(name, style: TextStyle(color: Colors.white, fontWeight: unread ? FontWeight.w700 : FontWeight.w400)),
      subtitle: Text(
        lastMessage, 
        style: TextStyle(color: unread ? Colors.white : Colors.white54, fontWeight: unread ? FontWeight.w600 : FontWeight.w300),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(time, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      onTap: () => context.push('/chat/$chatId'),
    );
  }
}
