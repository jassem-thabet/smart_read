import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';

class BookProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Book> books = [];
  bool isLoading = false;

  Future<void> searchBooks(String query) async {
    isLoading = true;
    notifyListeners();

    books = await _apiService.fetchBooks(query);

    isLoading = false;
    notifyListeners();
  }
}
