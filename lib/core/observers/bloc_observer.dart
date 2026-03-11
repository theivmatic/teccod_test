import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase<Object?> bloc) {
    super.onCreate(bloc);
    log('\x1B[38;2;255;255;255mCreated $bloc');
  }

  @override
  void onEvent(Bloc<Object?, Object?> bloc, Object? event) {
    super.onEvent(bloc, event);
    log('\x1B[38;2;255;255;255mEvent in ${bloc.runtimeType}: $event');
  }

  @override
  void onChange(BlocBase<Object?> bloc, Change<Object?> change) {
    super.onChange(bloc, change);
    log('\x1B[38;2;255;255;255mChanged state in $bloc from ${change.currentState.runtimeType}. to ${change.nextState.runtimeType}');
  }

  @override
  void onTransition(
    Bloc<Object?, Object?> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    log('\x1B[38;2;255;255;255mTransition in $bloc : ${transition.currentState.runtimeType} -> ${transition.nextState.runtimeType}');
  }

  @override
  void onClose(BlocBase<Object?> bloc) {
    super.onClose(bloc);
    log('\x1B[38;2;255;255;255mClosed $bloc');
  }

  @override
  void onError(BlocBase<Object?> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    log('\x1B[38;2;255;255;255mError in $bloc: $error\nStacktrace: $stackTrace');
  }
}
