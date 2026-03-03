import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/prompt_entity.dart';
import '../repositories/prompts_repository.dart';

class GetPromptsUseCase implements UseCase<List<PromptType>, NoParams> {
  final PromptsRepository repository;

  GetPromptsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<PromptType>>> call(NoParams params) async {
    return await repository.getPrompts();
  }
}
