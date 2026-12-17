import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/dog_cubit.dart';
import 'cubit/dog_state.dart';

class DogScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('10 собачек'),
      ),
      body: BlocBuilder<DogCubit, DogState>(
        builder: (context, state) {
          if (state is DogLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is DogErrorState) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text('Ошибка: ${state.message}'),
              ),
            );
          }
          if (state is DogLoadedState) {
            return GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: state.urls.length,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    state.urls[index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey,
                      child: Center(child: Text('Нет изображения')),
                    ),
                  ),
                );
              },
            );
          }
          return Container();
        },
      ),
    );
  }
}