import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_prompts_usecase.dart';
import 'prompts_event.dart';
import 'prompts_state.dart';

class PromptsBloc extends Bloc<PromptsEvent, PromptsState> {
  final GetPromptsUseCase getPromptsUseCase;

  PromptsBloc({required this.getPromptsUseCase}) : super(const PromptsInitial()) {
    on<GetPromptsEvent>(_onGetPrompts);
    on<RefreshPromptsEvent>(_onRefreshPrompts);
  }

  Future<void> _onGetPrompts(
      GetPromptsEvent event, Emitter<PromptsState> emit) async {
    emit(const PromptsLoading());
    final result = await getPromptsUseCase(const NoParams());
    result.fold(
      (failure) => emit(PromptsError(message: failure.message)),
      (prompts) => emit(PromptsLoaded(prompts: prompts)),
    );
  }

  Future<void> _onRefreshPrompts(
      RefreshPromptsEvent event, Emitter<PromptsState> emit) async {
    emit(const PromptsLoading());
    final result = await getPromptsUseCase(const NoParams());
    result.fold(
      (failure) => emit(PromptsError(message: failure.message)),
      (prompts) => emit(PromptsLoaded(prompts: prompts)),
    );
  }
}
