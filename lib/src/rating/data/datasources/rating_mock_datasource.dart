import '../../../../core/core.dart';
import '../../../authentication/data/models/api_user_model.dart';
import '../../domain/usecases/add_rate_usecase.dart';
import '../../domain/usecases/get_ratings_usecase.dart';
import '../models/api_rate_model.dart';
import 'rating_datasource.dart';

// @Injectable(as: RatingDatasource)
class RatingMockDatasource extends RatingDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  ApiRateModel _mockRate(int index) {
    return ApiRateModel(
      id: index,
      rate: (index % 5) + 1,
      comment: 'Mock rating comment #$index',
      user: ApiUserModel(
        id: index,
        name: 'Reviewer $index',
        mobile: '50000000$index',
        avatar: AttachmentEntity.fromNetwork(
          url: index.isEven
              ? 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=200&h=200&q=80'
              : 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=200&h=200&q=80',
        ),
        isVerified: true,
      ),
    );
  }

  @override
  Future<String> addRate(UpsertRateParams params) async {
    await Future<void>.delayed(_delay);
    return 'Rating added successfully';
  }

  @override
  Future<ApiPaginatedData<ApiRateModel>> getRating(GetRatingsParams params) async {
    await Future<void>.delayed(_delay);
    return ApiPaginatedData<ApiRateModel>(
      items: List.generate(10, (index) => _mockRate(index + 1 + ((params.page - 1) * 10))),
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
