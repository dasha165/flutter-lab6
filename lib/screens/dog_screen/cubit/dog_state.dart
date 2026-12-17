abstract class DogState {}

class DogLoadingState extends DogState {}

class DogLoadedState extends DogState {
  final List<String> urls;

  DogLoadedState({required this.urls});
}

class DogErrorState extends DogState {
  final String message;

  DogErrorState({required this.message});
}