import 'package:equatable/equatable.dart';
import '../../domain/entities/prompt_entity.dart';

abstract class PromptsState extends Equatable {
  const PromptsState();

  @override
  List<Object?> get props => [];
}

class PromptsInitial extends PromptsState {
  const PromptsInitial();
}

class PromptsLoading extends PromptsState {
  const PromptsLoading();
}

class PromptsLoaded extends PromptsState {
  final List<PromptType> prompts;

  const PromptsLoaded({required this.prompts});

  @override
  List<Object> get props => [prompts];
}

class PromptsError extends PromptsState {
  final String message;

  const PromptsError({required this.message});

  @override
  List<Object> get props => [message];
}
