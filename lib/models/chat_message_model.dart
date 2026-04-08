class ChatMessageModel {
  final String id, message;
  final bool isUser;
  final DateTime timestamp;

  const ChatMessageModel({
    required this.id, required this.message,
    required this.isUser, required this.timestamp,
  });
}