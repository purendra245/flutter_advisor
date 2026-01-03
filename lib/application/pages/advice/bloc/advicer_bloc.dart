import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'advicer_event.dart';
part 'advicer_state.dart';

class AdvicerBloc extends Bloc<AdvicerEvent, AdvicerState> {
  AdvicerBloc() : super(AdvicerInitial()) {
    on<AdvicerRequestedEvent>((event, emit) async {
      emit(AdvicerStateLoading());
      debugPrint("Fake event triggered");
      await Future<void>.delayed(const Duration(seconds: 2));
      debugPrint("Got advice after delay");
      // emit(AdvicerStateLoaded(advice: "Fake advice to test bloc"));
      emit(AdvicerStateError(errorMessage: "error message"));
    });
  }
}
