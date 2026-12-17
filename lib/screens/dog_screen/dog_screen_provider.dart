import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/dog_cubit.dart';
import 'dog_screen.dart';

class DogScreenProvider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<DogCubit>(
      create: (context) => DogCubit()..load(),
      child: DogScreen(),
    );
  }
}