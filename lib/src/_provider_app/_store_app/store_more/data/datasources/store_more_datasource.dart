import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';
import '../../domain/usecases/store_update_profile_use_case.dart';

abstract class StoreMoreDatasource {
  Future<Map<String, dynamic>> getUserData();
  Future<Map<String, dynamic>> updateUserData(StoreUpdateProfileParams params);
}

@Injectable(as: StoreMoreDatasource)
class StoreMoreDatasourceImpl extends StoreMoreDatasource {
  final DioHelper _apiHelper;

  StoreMoreDatasourceImpl(this._apiHelper);

  @override
  Future<Map<String, dynamic>> getUserData() async {
    return await _apiHelper.get(url: ApiConstants.addToApiUrlPath("profile"));
  }

  @override
  Future<Map<String, dynamic>> updateUserData(StoreUpdateProfileParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("profile"), body: params.toMap);
  }
}
