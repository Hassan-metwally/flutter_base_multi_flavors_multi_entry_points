import 'representative_more_datasource.dart';

// @Injectable(as: RepresentativeMoreDatasource)
class RepresentativeMoreMockDatasource extends RepresentativeMoreDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  @override
  Future<Map<String, dynamic>> getUserData() async {
    await Future<void>.delayed(_delay);
    return {
      'data': {
        'user': {
          'id': 1,
          'name': 'Mock Representative',
          'phone': '500000000',
          'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=200&h=200&q=80',
          'is_verified': true,
          'is_active': true,
          'provider_status': 'opened',
        },
      },
    };
  }
}
