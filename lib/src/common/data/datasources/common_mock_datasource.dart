import '../../../../core/core.dart';
import '../models/api_city_model.dart';
import '../models/api_common_model.dart';
import 'common_datasource.dart';

// @Injectable(as: CommonDatasource)
class CommonMockDatasource extends CommonDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  @override
  Future<void> changeLanguage(AppLanguageEnum lang) async {
    await Future<void>.delayed(_delay);
  }

  @override
  Future<List<ApiCityModel>> getCities() async {
    await Future<void>.delayed(_delay);
    return [
      ApiCityModel(id: 1, name: 'Riyadh'),
      ApiCityModel(id: 2, name: 'Jeddah'),
      ApiCityModel(id: 3, name: 'Dammam'),
      ApiCityModel(id: 4, name: 'Mecca'),
      ApiCityModel(id: 5, name: 'Medina'),
    ];
  }

  @override
  Future<List<ApiCommonModel>> getServices() async {
    await Future<void>.delayed(_delay);
    return [
      ApiCommonModel(id: 1, name: 'Grocery'),
      ApiCommonModel(id: 2, name: 'Pharmacy'),
      ApiCommonModel(id: 3, name: 'Restaurant'),
      ApiCommonModel(id: 4, name: 'Electronics'),
    ];
  }

  @override
  Future<List<ApiCommonModel>> getBanks() async {
    await Future<void>.delayed(_delay);
    return [
      ApiCommonModel(id: 1, name: 'Al Rajhi Bank'),
      ApiCommonModel(id: 2, name: 'Saudi National Bank'),
      ApiCommonModel(id: 3, name: 'Riyad Bank'),
      ApiCommonModel(id: 4, name: 'Banque Saudi Fransi'),
    ];
  }
}
