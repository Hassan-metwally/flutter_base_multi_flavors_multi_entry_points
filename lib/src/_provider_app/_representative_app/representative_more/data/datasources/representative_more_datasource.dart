import 'package:injectable/injectable.dart';

import '../../../../../../core/core.dart';

abstract class RepresentativeMoreDatasource {
  Future<Map<String, dynamic>> getUserData();
}

@Injectable(as: RepresentativeMoreDatasource)
class RepresentativeMoreDatasourceImpl extends RepresentativeMoreDatasource {
  final DioHelper _apiHelper;

  RepresentativeMoreDatasourceImpl(this._apiHelper);

  @override
  Future<Map<String, dynamic>> getUserData() async {
    return await _apiHelper.get(url: ApiConstants.addToApiUrlPath("profile"));
  }
}
