import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book_model.dart';
import '../providers/book_provider.dart';
import '../utils/constants.dart';

class AddEditBookScreen extends StatefulWidget {
  @override
  _AddEditBookScreenState createState() => _AddEditBookScreenState();
}

class _AddEditBookScreenState extends State<AddEditBookScreen> {
  final _formKey = GlobalKey<FormState>();
  String? id;
  String title = '';
  String author = '';
  String isbn = '';
  int quantity = 1;
  int totalQuantity = 1;
  List<String> issuedBy = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Book) {
      id = args.id;
      title = args.title;
      author = args.author;
      isbn = args.isbn;
      quantity = args.quantity;
      totalQuantity = args.totalQuantity;
      issuedBy = args.issuedBy;
    }
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final provider = Provider.of<BookProvider>(context, listen: false);
      
      if (id == null) {
        // New book: total quantity equals initial quantity
        provider.addBook(Book(id: DateTime.now().toString(), title: title, author: author, isbn: isbn, quantity: quantity, totalQuantity: quantity, issuedBy: []));
      } else {
        // Editing book: preserve the issuedBy list and totalQuantity limits
        provider.updateBook(Book(id: id!, title: title, author: author, isbn: isbn, quantity: quantity, totalQuantity: totalQuantity, issuedBy: issuedBy));
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(id == null ? 'Add Book' : 'Edit Book')),
      body: ResponsiveContainer(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  initialValue: title,
                  decoration: const InputDecoration(labelText: 'Book Title', border: OutlineInputBorder()),
                  validator: (val) => val!.isEmpty ? 'Enter a title' : null,
                  onSaved: (val) => title = val!,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  initialValue: author,
                  decoration: const InputDecoration(labelText: 'Author', border: OutlineInputBorder()),
                  validator: (val) => val!.isEmpty ? 'Enter author name' : null,
                  onSaved: (val) => author = val!,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  initialValue: isbn,
                  decoration: const InputDecoration(labelText: 'ISBN', border: OutlineInputBorder()),
                  validator: (val) => val!.isEmpty ? 'Enter ISBN' : null,
                  onSaved: (val) => isbn = val!,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  initialValue: quantity.toString(),
                  decoration: const InputDecoration(labelText: 'Current Quantity', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                  validator: (val) => int.tryParse(val!) == null ? 'Enter valid number' : null,
                  onSaved: (val) => quantity = int.parse(val!),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  onPressed: _saveForm,
                  child: const Text('Save Book'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}