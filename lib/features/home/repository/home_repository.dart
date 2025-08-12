import 'dart:convert';
import 'package:http/http.dart' as http;

class HomeRepository {
  Future<List<dynamic>> fetchImages() async {
    final response = await http
        .get(Uri.parse("https://picsum.photos/v2/list?page=1&limit=10"));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load images");
    }
  }
}
