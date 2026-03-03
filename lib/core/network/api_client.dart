import 'package:dio/dio.dart';
import '../constants/app_strings.dart';

class ApiClient {
  late final Dio _dio;
  //late final Dio _promptsDio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppStrings.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // _promptsDio = Dio(
    //   BaseOptions(
    //     baseUrl: AppStrings.baseUrl,
    //     connectTimeout: const Duration(seconds: 30),
    //     receiveTimeout: const Duration(seconds: 30),
    //     headers: {
    //       'Content-Type': 'application/json',
    //       'Accept': 'application/json',
    //     },
    //   ),
    // );

    _addInterceptors();
  }

  void _addInterceptors() {
    final logInterceptor = LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
      requestHeader: true,
    );

    _dio.interceptors.add(logInterceptor);
    //_promptsDio.interceptors.add(logInterceptor);
  }

  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  //  _promptsDio.options.headers['Authorization'] = 'Bearer $token';
  }

  void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
    //_promptsDio.options.headers.remove('Authorization');
  }

  Dio get dio => _dio;
 // Dio get promptsDio => _promptsDio;
}
