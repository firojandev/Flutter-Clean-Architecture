import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/constants/app_strings.dart';
import '../models/prompt_model.dart';

abstract class PromptsRemoteDataSource {
  Future<List<PromptTypeModel>> getPrompts();
}

class PromptsRemoteDataSourceImpl implements PromptsRemoteDataSource {
  final ApiClient apiClient;

  PromptsRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<PromptTypeModel>> getPrompts() async {
    try {
      final response = await apiClient.dio.get(
        AppStrings.promptsEndpoint,
      );

      final responseData = response.data as Map<String, dynamic>;

      if (responseData['status'] == true) {
        final dataList = responseData['data'] as List<dynamic>;
        return dataList
            .map((item) =>
                PromptTypeModel.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          message: responseData['message'] ?? AppStrings.serverError,
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthException(message: AppStrings.sessionExpired);
      }
      if (e.response != null) {
        throw ServerException(message: AppStrings.serverError);
      }
      throw NetworkException(message: AppStrings.networkError);
    } on ServerException {
      rethrow;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException(message: AppStrings.unknownError);
    }
  }
}
