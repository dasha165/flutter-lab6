import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../services/dog_service.dart';
import 'dog_state.dart';

class DogCubit extends Cubit<DogState> {
  DogCubit() : super(DogLoadingState());

  final DogService _service = DogService();

  Future<void> load() async {
    emit(DogLoadingState());
    try {
      final urls = await _service.getImages();
      emit(DogLoadedState(urls: urls));
    } catch (e) {
      emit(DogErrorState(message: e.toString()));
    }
  }
}