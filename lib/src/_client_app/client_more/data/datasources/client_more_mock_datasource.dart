import '../../domain/usecases/client_update_profile_use_case.dart';
import 'client_more_datasource.dart';

// @Injectable(as: ClientMoreDatasource)
class ClientMoreMockDatasource extends ClientMoreDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  Map<String, dynamic> _mockUser({String? name}) {
    return {
      'id': 1,
      'name': name ?? 'Mock Client',
      'phone': '500000000',
      'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=200&h=200&q=80',
      'is_verified': true,
      'is_active': true,
    };
  }

  Map<String, dynamic> _wrapUser(Map<String, dynamic> user) => {
    'data': {'user': user},
  };

  @override
  Future<Map<String, dynamic>> getClientData() async {
    await Future<void>.delayed(_delay);
    return _wrapUser(_mockUser());
  }

  @override
  Future<Map<String, dynamic>> updateClientData(ClientUpdateProfileParams params) async {
    await Future<void>.delayed(_delay);
    return _wrapUser(_mockUser(name: params.name.isEmpty ? 'Mock Client' : params.name));
  }
}
