import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/prompt_entity.dart';

abstract class PromptsRepository {
  Future<Either<Failure, List<PromptType>>> getPrompts();
}
