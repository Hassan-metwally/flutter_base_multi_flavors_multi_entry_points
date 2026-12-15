import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../../../common/data/models/users/api_client_model.dart';
import '../../../../common/domain/entity/users/client_entity.dart';
import '../../domain/repositories/client_more_repository.dart';
import '../../domain/usecases/client_update_profile_use_case.dart';
import '../datasources/client_more_datasource.dart';

@Injectable(as: ClientMoreRepository)
class ClientMoreRepositoryImp implements ClientMoreRepository {
  final ClientMoreDatasource _dataSource;
  final SecureStorageRepository _secureStorage;

  const ClientMoreRepositoryImp(this._dataSource, this._secureStorage);
  @override
  DomainServiceType<ClientEntity> getClientData() async {
    return await failureCollect<ClientEntity>(() async {
      final result = await _dataSource.getClientData();
      final data = ApiClientModel.fromJson(result['data']["user"]);
      return Right(data.map);
    });
  }

  @override
  DomainServiceType<ClientEntity> updateClientData(ClientUpdateProfileParams params) async {
    return await failureCollect<ClientEntity>(() async {
      final result = await _dataSource.updateClientData(params);
      final ClientEntity data = ApiClientModel.fromJson(result['data']["user"]).map;
      await _secureStorage.setCachedUser(data.mapToCacheEntity);
      return Right(data);
    });
  }
}
