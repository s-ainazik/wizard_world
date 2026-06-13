import 'dart:convert';

import 'package:http/http.dart';

import '../model/char_model.dart';

class CharApi {
  Future<List<CharModel>> getChars() async {
    final url = Uri.parse(
      'https://potterapi-fedeperin.vercel.app/en/characters',
    );

    final response = await get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((item) => CharModel.fromJson(item)).toList();
    }

    throw Exception('Something went wrong');
  }
}
