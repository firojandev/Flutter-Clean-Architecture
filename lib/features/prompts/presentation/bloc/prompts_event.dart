import 'package:equatable/equatable.dart';

abstract class PromptsEvent extends Equatable {
  const PromptsEvent();

  @override
  List<Object> get props => [];
}

class GetPromptsEvent extends PromptsEvent {
  const GetPromptsEvent();
}

class RefreshPromptsEvent extends PromptsEvent {
  const RefreshPromptsEvent();
}
