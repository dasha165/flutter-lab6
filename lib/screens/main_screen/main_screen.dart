import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/main_screen_cubit.dart';
import 'cubit/main_screen_state.dart';
import '../history_screen/history_screen_provider.dart';
import '../dog_screen/dog_screen_provider.dart';

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _formKey = GlobalKey<FormState>();
  final _massController = TextEditingController();
  final _radiusController = TextEditingController();
  bool _agreement = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.history),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HistoryScreenProvider(),
              ),
            );
          },
        ),
        title: Text('Лабораторная работа'),
        actions: [
          IconButton(
            icon: Icon(Icons.pets),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DogScreenProvider(),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<MainScreenCubit, MainScreenState>(
        builder: (context, state) {
          if (state is MainScreenCalculatedState) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Text(
                      'Ускорение свободного падения:',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 20.0),
                    ),
                    const SizedBox(height: 20.0),
                    Text(
                      '${state.g.toStringAsFixed(3)} м/с²',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30.0),
                    ElevatedButton(
                      onPressed: () {
                        BlocProvider.of<MainScreenCubit>(context).reset();
                      },
                      child: const Text('Назад'),
                    ),
                  ],
                ),
              ),
            );
          }
          return Container(
            padding: const EdgeInsets.all(10.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: <Widget>[
                  const Text(
                    'Масса небесного тела:',
                    style: TextStyle(fontSize: 20.0),
                  ),
                  TextFormField(
                    controller: _massController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.isEmpty) return 'Пожалуйста, введите массу';
                      if (double.tryParse(value) == null) {
                        return 'Введите число';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20.0),
                  const Text(
                    'Радиус небесного тела:',
                    style: TextStyle(fontSize: 20.0),
                  ),
                  TextFormField(
                    controller: _radiusController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.isEmpty) return 'Пожалуйста, введите радиус';
                      if (double.tryParse(value) == null) {
                        return 'Введите число';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20.0),
                  CheckboxListTile(
                    value: _agreement,
                    title: new Text(
                      'Я ознакомлен с документом "Согласие на обработку персональных данных"',
                    ),
                    onChanged: (bool? value) =>
                        setState(() => _agreement = value!),
                  ),
                  const SizedBox(height: 20.0),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (_agreement) {
                          final mass = double.parse(_massController.text);
                          final radius = double.parse(_radiusController.text);
                          BlocProvider.of<MainScreenCubit>(context)
                              .calculate(mass, radius);
                        }
                      }
                    },
                    child: const Text('Проверить'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}