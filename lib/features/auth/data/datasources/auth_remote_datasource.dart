import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/constants/app_strings.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthUserModel> login({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<AuthUserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.dio.post(
        AppStrings.loginEndpoint,
        data: {
          'email': email,
          'password': password,
        },
      );

      final responseData = response.data as Map<String, dynamic>;

      if (responseData['success'] == true) {
        return AuthUserModel.fromJson(responseData);
      } else {
        throw AuthException(
          message: responseData['message'] ?? AppStrings.invalidCredentials,
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        final data = e.response!.data as Map<String, dynamic>?;
        throw AuthException(
          message: data?['message'] ?? AppStrings.serverError,
        );
      }
      throw NetworkException(message: AppStrings.networkError);
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException(message: AppStrings.unknownError);
    }
  }
}
