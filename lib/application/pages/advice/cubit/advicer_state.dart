part of 'advicer_cubit.dart';

sealed class AdvicerCubitState extends Equatable {
  const AdvicerCubitState();

  @override
  List<Object> get props => [];
}

final class AdvicerInitial extends AdvicerCubitState {
  const AdvicerInitial();
}

class AdvicerStateLoading extends AdvicerCubitState {
  const AdvicerStateLoading();
}

class AdvicerStateLoaded extends AdvicerCubitState {
  final String advice;
  const AdvicerStateLoaded({required this.advice});

  @override
  List<Object> get props => [advice];
}

class AdvicerStateError extends AdvicerCubitState {
  final String errorMessage;
  const AdvicerStateError({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
