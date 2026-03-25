import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/message_model.dart';
import '../services/messaging_service.dart';
import '../../../theme/antigravity_theme.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  const ChatScreen({super.key, required this.chatId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final MessagingService _messagingService = MessagingService();

  void _send() {
    if (_controller.text.trim().isEmpty) return;
    _messagingService.sendMessage(widget.chatId, _controller.text.trim());
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AntigravityTheme.background,
      appBar: AppBar(
        backgroundColor: AntigravityTheme.background.withOpacity(0.9), // Cam hissi
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('@neural.art', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Colors.white)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<List<MessageModel>>(
                stream: _messagingService.streamMessages(widget.chatId),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const SizedBox();
                  final messages = snapshot.data!;
                  
                  return ListView.builder(
                    reverse: true, // Optimizes layout for chat
                    physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      final isMe = msg.senderId == 'me';
                      return _buildMessageBubble(msg.text, isMe);
                    },
                  );
                },
              ),
            ),
            _buildInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12, left: 24, right: 24),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF000000) : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(24),
          border: isMe ? Border.all(color: Colors.white.withOpacity(0.2), width: 0.5) : null,
        ),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w300)),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
      color: AntigravityTheme.background,
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF111111),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white10),
              ),
              child: TextField(
                controller: _controller,
                style: const TextStyle(color: Colors.white, fontSize: 15),
                decoration: const InputDecoration(
                  hintText: 'Mesaj gönder...',
                  hintStyle: TextStyle(color: Colors.white30, fontWeight: FontWeight.w300),
                  border: InputBorder.none,
                ),
                onSubmitted: (_) => _send(),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _send,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_upward, color: Colors.black, size: 20),
            ),
          )
        ],
      ),
    );
  }
}
