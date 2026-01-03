import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import '../../../../domain/failure/failures.dart';
import '../../../../domain/use_cases/advicer_usecase.dart';

part 'advicer_state.dart';

const generalFailureMessage = 'Ups, something gone wrong. Please try again!';
const serverFailureMessage = 'Ups, API Error. please try again!';
const cacheFailureMessage = 'Ups, chache failed. Please try again!';

class AdvicerCubit extends Cubit<AdvicerCubitState> {
  final AdvicerUsecase advicerUsecase;
  AdvicerCubit({required this.advicerUsecase}) : super(AdvicerInitial());

  void adviseRequested() async {
    emit(AdvicerStateLoading());
    debugPrint("Fake event triggered");
    final failureOrAdvice = await advicerUsecase.getAdvice();
    debugPrint("Got advice after delay");
    failureOrAdvice.fold(
      (failure) =>
          emit(AdvicerStateError(errorMessage: _mapFailureToMessage(failure))),
      (advice) => emit(AdvicerStateLoaded(advice: advice.advice)),
    );
  }

  String _mapFailureToMessage(Failures failure) {
    // switch (failure.runtimeType) {
    //   case ServerFailure _:
    //     return serverFailureMessage;
    //   case CacheFailure _:
    //     return cacheFailureMessage;
    //   default:
    //     return generalFailureMessage;
    // }

    if (failure is ServerFailure) {
      return serverFailureMessage;
    } else if (failure is CacheFailure) {
      return cacheFailureMessage;
    } else {
      return generalFailureMessage;
    }
  }
}
