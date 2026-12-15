import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/entities/norification_entity.dart';
import '../../domain/usecases/get_notifications_use_case.dart';
import '../../domain/usecases/read_notification_usecase.dart';
import '../models/api_notification_model.dart';
import 'notification_data_source.dart';

// @Injectable(as: NotificationDataSource)
class NotificationMockDataSource implements NotificationDataSource {
  static const Duration _delay = Duration(milliseconds: 400);

  static const List<NotificationType> _mockTypes = [
    NotificationType.chat,
    NotificationType.wallet,
    NotificationType.productOrder,
    NotificationType.adminNotification,
    NotificationType.rate,
  ];

  ApiNotificationModel _mockNotification(int index) {
    final type = _mockTypes[index % _mockTypes.length];
    return ApiNotificationModel(
      id: '$index',
      title: 'Mock notification $index',
      body: 'This is a mock notification body for item #$index.',
      isRead: index.isOdd,
      createdAt: DateTime.now().subtract(Duration(hours: index)).toIso8601String(),
      notificationType: type.json,
      redirectionId: index,
      type: type,
    );
  }

  @override
  Future<ApiPaginatedData<ApiNotificationModel>> getNotifications(GetNotificationsParams params) async {
    await Future<void>.delayed(_delay);
    final page = params.page ?? 1;
    return ApiPaginatedData<ApiNotificationModel>(
      items: List.generate(10, (index) => _mockNotification(index + 1 + ((page - 1) * 10))),
      pageInfo: PageInfo(
        currentPage: page,
        countPerPage: 10,
        totalPages: 3,
        lastPage: 3,
        totalItemsCount: 30,
      ),
    );
  }

  @override
  Future<Unit> markAllNotificationAsRead() async {
    await Future<void>.delayed(_delay);
    return unit;
  }

  @override
  Future<int> getUnreadNotificationsCount() async {
    await Future<void>.delayed(_delay);
    return 5;
  }

  @override
  Future<Unit> readNotification(ReadNotificationParams params) async {
    await Future<void>.delayed(_delay);
    return unit;
  }
}
