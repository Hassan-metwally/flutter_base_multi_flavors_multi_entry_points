import '../models/api_statistics_model.dart';
import 'statistics_datasource.dart';

// @Injectable(as: StatisticsDatasource)
class StatisticsMockDatasource extends StatisticsDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  @override
  Future<ApiStatisticsModel> getStatistics() async {
    await Future<void>.delayed(_delay);
    return ApiStatisticsModel(
      newOrdersCount: 12,
      inProgressOrdersCount: 8,
      finishedOrdersCount: 25,
      completedOrdersCount: 40,
      remainingOrdersCount: 5,
    );
  }
}
