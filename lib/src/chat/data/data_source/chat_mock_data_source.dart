import '../../domain/entities/chat_information_entity.dart';
import '../../domain/entities/chat_message_type_enum.dart';
import '../../domain/entities/chat_page_input.dart';
import '../../domain/use_cases/get_chat_messages_use_case.dart';
import '../../domain/use_cases/send_chat_message_use_case.dart';
import '../models/api_chat_message_model.dart';
import '../models/api_message_author.dart';
import 'chat_data_source.dart';

// @Injectable(as: ChatDataSource)
class ChatMockDataSource implements ChatDataSource {
  static const Duration _delay = Duration(milliseconds: 400);

  static const ApiMessageAuthor _currentUser = ApiMessageAuthor(
    id: 1,
    name: 'Mock Me',
    avatar: '',
    type: 'client',
  );

  static const ApiMessageAuthor _otherUser = ApiMessageAuthor(
    id: 2,
    name: 'Mock Support',
    avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=200&h=200&q=80',
    type: 'provider',
  );

  ApiChatMessageModel _mockMessage({
    required int id,
    required String text,
    required ApiMessageAuthor author,
    DateTime? createdAt,
  }) {
    return ApiChatMessageModel(
      id: id,
      type: ChatMessageType.text.jsonValue,
      messageText: text,
      messageType: ChatMessageType.text.jsonValue,
      createdAt: createdAt ?? DateTime.now().subtract(Duration(minutes: id * 3)),
      isRead: true,
      author: author,
    );
  }

  @override
  Future<IChatDetailsEntity> getChatInformation(IChatPageInput params) async {
    await Future<void>.delayed(_delay);
    return ClientChatDetailsEntity(
      id: params.chatId ?? params.orderId,
      currentUser: _currentUser.map,
      otherUser: _otherUser.map,
    );
  }

  @override
  Future<List<ApiChatMessageModel>> getMessages(GetChatMessagesParams params) async {
    await Future<void>.delayed(_delay);
    return [
      _mockMessage(id: 1, text: 'Hello! How can I help you today?', author: _otherUser),
      _mockMessage(id: 2, text: 'I have a question about my order.', author: _currentUser),
      _mockMessage(id: 3, text: 'Sure, I can help with that. What do you need?', author: _otherUser),
      _mockMessage(id: 4, text: 'Can you confirm the delivery status?', author: _currentUser),
      _mockMessage(id: 5, text: 'Your order is on the way and should arrive soon.', author: _otherUser),
    ];
  }

  @override
  Future<ApiChatMessageModel> sendMessage(SendChatMessageParams params) async {
    await Future<void>.delayed(_delay);
    return _mockMessage(
      id: DateTime.now().millisecondsSinceEpoch,
      text: params.message.isEmpty ? 'Mock media message' : params.message,
      author: _currentUser,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<void> setMessagesAsRead(int orderId) async {
    await Future<void>.delayed(_delay);
  }
}
