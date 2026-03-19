import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book_model.dart';

class BookProvider with ChangeNotifier {
  List<Book> _books = [];
  bool _isLoading = false;

  List<Book> get books => _books;
  bool get isLoading => _isLoading;

  BookProvider() {
    loadBooks();
  }

  Future<void> loadBooks() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final String? booksString = prefs.getString('booksData');
    
    if (booksString != null) {
      final List<dynamic> decoded = jsonDecode(booksString);
      _books = decoded.map((item) => Book.fromJson(item)).toList();
    }
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_books.map((b) => b.toJson()).toList());
    await prefs.setString('booksData', encoded);
  }

  void addBook(Book book) {
    _books.add(book);
    _saveData();
    notifyListeners();
  }

  void updateBook(Book updatedBook) {
    final index = _books.indexWhere((b) => b.id == updatedBook.id);
    if (index != -1) {
      _books[index] = updatedBook;
      _saveData();
      notifyListeners();
    }
  }

  void deleteBook(String id) {
    _books.removeWhere((b) => b.id == id);
    _saveData();
    notifyListeners();
  }

  // --- SECURE INVENTORY LOGIC ---
  void issueBook(String id, String userEmail) {
    final index = _books.indexWhere((b) => b.id == id);
    if (index != -1) {
      Book book = _books[index];
      // Check if stock exists AND user hasn't already issued it
      if (book.quantity > 0 && !book.issuedBy.contains(userEmail)) {
        book.quantity -= 1;
        book.issuedBy.add(userEmail);
        _saveData();
        notifyListeners();
      }
    }
  }

  void returnBook(String id, String userEmail) {
    final index = _books.indexWhere((b) => b.id == id);
    if (index != -1) {
      Book book = _books[index];
      // Only allow return if this specific user holds the book
      if (book.issuedBy.contains(userEmail)) {
        book.quantity += 1;
        book.issuedBy.remove(userEmail);
        
        // Failsafe limit
        if (book.quantity > book.totalQuantity) {
          book.quantity = book.totalQuantity;
        }
        
        _saveData();
        notifyListeners();
      }
    }
  }
}