import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../../../../common/data/models/users/api_store_model.dart';
import '../../../../../common/domain/entity/users/store_entity.dart';
import '../../domain/repositories/store_more_repository.dart';
import '../../domain/usecases/store_update_profile_use_case.dart';
import '../datasources/store_more_datasource.dart';

@Injectable(as: StoreMoreRepository)
class StoreMoreRepositoryImp implements StoreMoreRepository {
  final StoreMoreDatasource _dataSource;
  final SecureStorageRepository _secureStorage;

  const StoreMoreRepositoryImp(this._dataSource, this._secureStorage);

  @override
  DomainServiceType<StoreEntity> getUserData() async {
    return await failureCollect<StoreEntity>(() async {
      final result = await _dataSource.getUserData();
      final data = ApiStoreModel.fromJson(result['data']["user"]);
      return Right(data.map);
    });
  }

  @override
  DomainServiceType<StoreEntity> updateUserData(StoreUpdateProfileParams params) async {
    return await failureCollect<StoreEntity>(() async {
      final result = await _dataSource.updateUserData(params);
      final data = ApiStoreModel.fromJson(result['data']["user"]).map;
      await _secureStorage.setCachedUser(data.mapToCacheEntity);
      return Right(data);
    });
  }
}
