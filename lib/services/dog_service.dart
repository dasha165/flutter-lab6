import 'dart:convert';
import 'package:http/http.dart' as http;

class DogService {
  static const String _baseUrl =
      'https://dog.ceo/api/breeds/image/random/10';

  Future<List<String>> getImages() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final List<dynamic> urls = jsonData['message'];
      return urls.cast<String>();
    } else {
      throw Exception('Ошибка загрузки: ${response.statusCode}');
    }
  }
}