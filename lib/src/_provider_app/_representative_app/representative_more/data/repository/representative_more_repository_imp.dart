import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../../../../common/data/models/users/api_representative_model.dart';
import '../../../../../common/domain/entity/users/representative_entity.dart';
import '../../domain/repositories/representative_more_repository.dart';
import '../datasources/representative_more_datasource.dart';

@Injectable(as: RepresentativeMoreRepository)
class RepresentativeMoreRepositoryImp implements RepresentativeMoreRepository {
  final RepresentativeMoreDatasource _dataSource;

  const RepresentativeMoreRepositoryImp(this._dataSource);

  @override
  DomainServiceType<RepresentativeEntity> getUserData() async {
    return await failureCollect<RepresentativeEntity>(() async {
      final result = await _dataSource.getUserData();
      final data = ApiRepresentativeModel.fromJson(result['data']["user"]);
      return Right(data.map);
    });
  }
}
