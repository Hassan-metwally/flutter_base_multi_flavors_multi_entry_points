import '../../../../core/core.dart';
import '../../../chat/data/models/api_chat_message_model.dart';
import '../../../chat/data/models/api_message_author.dart';
import '../../../chat/domain/entities/chat_message_type_enum.dart';
import '../../domain/usecases/get_chats_inbox_usecase.dart';
import '../models/api_chats_inbox_model.dart';
import 'chats_inbox_datasource.dart';

// @Injectable(as: ChatsInboxDatasource)
class ChatsInboxMockDatasource extends ChatsInboxDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  ApiMessageAuthor _mockUser(int index) {
    return ApiMessageAuthor(
      id: index,
      name: 'Chat User $index',
      avatar: index.isEven
          ? 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=200&h=200&q=80'
          : 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=200&h=200&q=80',
      type: 'client',
    );
  }

  ApiChatMessageModel _mockLastMessage(int index, ApiMessageAuthor author) {
    return ApiChatMessageModel(
      id: index,
      type: ChatMessageType.text.jsonValue,
      messageText: 'Last mock message #$index',
      messageType: ChatMessageType.text.jsonValue,
      createdAt: DateTime.now().subtract(Duration(hours: index)),
      isRead: index.isOdd,
      author: author,
    );
  }

  ApiChatInboxModel _mockInboxItem(int index) {
    final user = _mockUser(index);
    final lastMessage = _mockLastMessage(index, user);
    return ApiChatInboxModel(
      id: index,
      type: 'order',
      orderId: '$index',
      lastMessageEntity: lastMessage,
      messages: [lastMessage],
      user: user,
      unreadCount: index.isEven ? 0 : index % 5,
    );
  }

  @override
  Future<ApiPaginatedData<ApiChatInboxModel>> getChatsInbox(GetChatLogsParams params) async {
    await Future<void>.delayed(_delay);
    return ApiPaginatedData<ApiChatInboxModel>(
      items: List.generate(10, (index) => _mockInboxItem(index + 1 + ((params.page - 1) * 10))),
      pageInfo: PageInfo(
        currentPage: params.page,
        countPerPage: 10,
        totalPages: 3,
        lastPage: 3,
        totalItemsCount: 30,
      ),
    );
  }
}
