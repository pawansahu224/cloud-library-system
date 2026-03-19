class Book {
  String id;
  String title;
  String author;
  String isbn;
  int quantity; // Current available stock
  int totalQuantity; // Maximum stock limit
  List<String> issuedBy; // List of student emails who hold the book

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.isbn,
    required this.quantity,
    required this.totalQuantity,
    required this.issuedBy,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'isbn': isbn,
        'quantity': quantity,
        'totalQuantity': totalQuantity,
        'issuedBy': issuedBy,
      };

  factory Book.fromJson(Map<String, dynamic> json) => Book(
        id: json['id'],
        title: json['title'],
        author: json['author'],
        isbn: json['isbn'],
        quantity: json['quantity'],
        totalQuantity: json['totalQuantity'] ?? json['quantity'],
        issuedBy: json['issuedBy'] != null ? List<String>.from(json['issuedBy']) : [],
      );
}