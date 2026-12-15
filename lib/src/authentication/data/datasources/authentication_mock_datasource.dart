import '../../domain/usecases/_client_register_use_case.dart';
import '../../domain/usecases/_store_register_use_case.dart';
import '../../domain/usecases/can_update_phone_use_case.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/resend_otp_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';
import 'authentication_datasource.dart';

// @Injectable(as: AuthenticationDatasource)
class AuthenticationMockDatasource extends AuthenticationDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  Map<String, dynamic> _mockUser({String? phone, String? name}) {
    return {
      'id': 1,
      'name': name ?? 'Mock User',
      'phone': phone ?? '500000000',
      'avatar': null,
      'is_verified': true,
      'provider_status': 'active',
    };
  }

  Map<String, dynamic> _mockAuthData({String? phone, String? name}) {
    return {
      'token': 'mock_access_token',
      'user': _mockUser(phone: phone, name: name),
    };
  }

  Map<String, dynamic> _wrap(Map<String, dynamic> data) => {'data': data};

  @override
  Future<Map<String, dynamic>> login(LoginParams params) async {
    await Future<void>.delayed(_delay);
    return _wrap(_mockAuthData(phone: params.phone));
  }

  @override
  Future<Map<String, dynamic>> clientRegister(UserRegisterParams params) async {
    await Future<void>.delayed(_delay);
    return _wrap(_mockAuthData(phone: params.phone, name: params.name));
  }

  @override
  Future<Map<String, dynamic>> storeRegister(StoreRegisterParams params) async {
    await Future<void>.delayed(_delay);
    return _wrap(_mockAuthData(phone: params.phone, name: params.name));
  }

  @override
  Future<Map<String, dynamic>> verifyOtp(VerifyOtpParams params) async {
    await Future<void>.delayed(_delay);
    return _wrap(_mockAuthData(phone: params.phone));
  }

  @override
  Future<Map<String, dynamic>> resendOtp(ResendOtpParams params) async {
    await Future<void>.delayed(_delay);
    return {'data': {'message': 'OTP resent successfully'}};
  }

  @override
  Future<Map<String, dynamic>> canUpdateMobile(CanUpdatePhoneParams params) async {
    await Future<void>.delayed(_delay);
    return {'data': {'message': 'Phone can be updated'}};
  }

  @override
  Future<Map<String, dynamic>> logOut() async {
    await Future<void>.delayed(_delay);
    return {'data': {'message': 'Logged out successfully'}};
  }

  @override
  Future<dynamic> deleteAccount() async {
    await Future<void>.delayed(_delay);
    return {'data': {'message': 'Account deleted successfully'}};
  }
}
