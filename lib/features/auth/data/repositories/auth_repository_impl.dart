import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  final ApiClient apiClient;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
    required this.apiClient,
  });

  @override
  Future<Either<Failure, AuthUser>> login({
    required String email,
    required String password,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }

    try {
      final authUser = await remoteDataSource.login(
        email: email,
        password: password,
      );

      // Cache token and user data
      await localDataSource.cacheToken(authUser.token);
      await localDataSource.cacheUserData(
        userId: authUser.userId,
        name: authUser.user.name,
        email: authUser.user.email,
        photo: authUser.user.photo,
      );

      // Set token in API client for subsequent requests
      apiClient.setAuthToken(authUser.token);

      return Right(authUser);
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return const Left(UnknownFailure(message: 'An unknown error occurred.'));
    }
  }

  @override
  Future<Either<Failure, bool>> logout() async {
    try {
      await localDataSource.clearCache();
      apiClient.clearAuthToken();
      return const Right(true);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return const Left(UnknownFailure(message: 'Failed to logout.'));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final isLoggedIn = await localDataSource.getIsLoggedIn();
      if (isLoggedIn) {
        final token = await localDataSource.getCachedToken();
        if (token != null) {
          apiClient.setAuthToken(token);
        }
      }
      return Right(isLoggedIn);
    } catch (e) {
      return const Right(false);
    }
  }

  @override
  Future<Either<Failure, AuthUser?>> getCachedUser() async {
    try {
      final token = await localDataSource.getCachedToken();
      return Right(null);
    } catch (e) {
      return const Right(null);
    }
  }
}
