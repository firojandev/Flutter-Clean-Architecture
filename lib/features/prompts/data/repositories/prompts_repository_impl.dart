import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/prompt_entity.dart';
import '../../domain/repositories/prompts_repository.dart';
import '../datasources/prompts_remote_datasource.dart';

class PromptsRepositoryImpl implements PromptsRepository {
  final PromptsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  PromptsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<PromptType>>> getPrompts() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection.'));
    }

    try {
      final prompts = await remoteDataSource.getPrompts();
      return Right(prompts);
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return const Left(UnknownFailure(message: 'Failed to load prompts.'));
    }
  }
}
