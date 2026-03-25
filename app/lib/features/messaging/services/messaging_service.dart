import 'dart:async';
import '../models/message_model.dart';

class MessagingService {
  static final MessagingService _instance = MessagingService._internal();
  factory MessagingService() => _instance;
  MessagingService._internal();

  final Map<String, StreamController<List<MessageModel>>> _chatControllers = {};
  final Map<String, List<MessageModel>> _messagesData = {};

  // Gerçek zamanlı mesaj akışı
  Stream<List<MessageModel>> streamMessages(String chatId) {
    if (!_chatControllers.containsKey(chatId)) {
      _chatControllers[chatId] = StreamController<List<MessageModel>>.broadcast();
      _messagesData[chatId] = [
        MessageModel(
          id: '1', 
          senderId: 'them', 
          text: 'Lossless Studio arayüzü efsane olmuş! 🚀', 
          timestamp: DateTime.now().subtract(const Duration(minutes: 5))
        ),
      ];
      Future.delayed(const Duration(milliseconds: 100), () {
         _chatControllers[chatId]!.add(List.from(_messagesData[chatId]!));
      });
    }
    return _chatControllers[chatId]!.stream;
  }

  // Mesaj Gönderme
  Future<void> sendMessage(String chatId, String text, {String sender = 'me'}) async {
    final newMsg = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: sender,
      text: text,
      timestamp: DateTime.now(),
    );

    // Optimistic UI: UI anında güncellenir
    _messagesData[chatId]!.insert(0, newMsg); 
    _chatControllers[chatId]!.add(List.from(_messagesData[chatId]!));

    // Ağ Gecikmesi Simülasyonu
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Otomatik yanıt simülasyonu
    if (sender == 'me') {
       Future.delayed(const Duration(seconds: 2), () {
           sendMessage(chatId, "Gerçek zamanlı gRPC WebSocket simülasyonu harika hissettiriyor. 🌌", sender: 'them');
       });
    }
  }
}
