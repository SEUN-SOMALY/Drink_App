import 'dart:convert';

import 'package:drink_app/model/coffe_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<Drink>> getApi() async {
    final url = Uri.parse("http://10.0.2.2:8000/api/drink");
    final response = await http.get(url);
    List<dynamic> data = jsonDecode(response.body);
    return data.map((e) => Drink.fromJson(e)).toList();
  }
}
