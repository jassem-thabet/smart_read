import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class ApiService {
  Future<List<Book>> fetchBooks(String query) async {
    final url =
        'https://www.googleapis.com/books/v1/volumes?q=$query';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List booksJson = data['items'];

      return booksJson.map((e) => Book.fromJson(e)).toList();
    } else {
      throw Exception('Erreur lors du chargement des livres');
    }
  }
}
