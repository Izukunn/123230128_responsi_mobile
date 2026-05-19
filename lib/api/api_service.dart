import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiUrl = 'https://www.freetogame.com/api/games';

  static Future<List<dynamic>> getGames() async {
    final response = await http.get(Uri.parse(apiUrl));

    if(response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal mengambil data dari API');
    }
  }

  static Future<Map<String, dynamic>> getGameDetail(int id) async {
    final response = await http.get(Uri.parse('https://www.freetogame.com/api/game?id=$id'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal mengambil detail game');
    }
  }
}