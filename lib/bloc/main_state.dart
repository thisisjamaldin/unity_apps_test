class MainState {}

class MainErrorState extends MainState {}

class MainSuccessState extends MainState {
  String image;
  MainSuccessState({
    required this.image,
  });
}

class MainLoadingState extends MainState {}
