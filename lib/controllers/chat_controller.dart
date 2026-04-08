import 'package:flutter/foundation.dart';
import '../models/chat_message_model.dart';
import '../constants/app_strings.dart';

class ChatController extends ChangeNotifier {
  final List<ChatMessageModel> _messages = [
    ChatMessageModel(id:'0', message: AppStrings.botGreeting,
        isUser: false, timestamp: DateTime.now()),
  ];
  bool _isTyping = false;

  List<ChatMessageModel> get messages  => List.unmodifiable(_messages);
  bool                   get isTyping  => _isTyping;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    _messages.add(ChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      message: text.trim(), isUser: true, timestamp: DateTime.now(),
    ));
    _isTyping = true; notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1800));
    _messages.add(ChatMessageModel(
      id: '${DateTime.now().millisecondsSinceEpoch}b',
      message: AppStrings.botReply, isUser: false, timestamp: DateTime.now(),
    ));
    _isTyping = false; notifyListeners();
  }
}