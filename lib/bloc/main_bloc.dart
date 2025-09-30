import 'dart:math';

import 'package:unity_apps/bloc/main_event.dart';
import 'package:unity_apps/bloc/main_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//should get from api
String image =
    'https://create.microsoft.com/_next/image?url=https%3A%2F%2Fcdn.create.microsoft.com%2Fimages%2Fimage-creator-T02_juice.webp&w=1920&q=90';

class MainBloc extends Bloc<MainEvent, MainState> {
  MainBloc() : super(MainLoadingState()) {
    on<MainGenerateEvent>(_generate);
  }

  _generate(MainGenerateEvent event, emit) async {
    emit(MainLoadingState());
    try {
      await Future.delayed(Duration(seconds: 2));
      if (Random().nextBool()) {
        emit(MainSuccessState(image: image));
      } else {
        throw Exception();
      }
    } catch (_) {
      emit(MainErrorState());
    }
  }
}
