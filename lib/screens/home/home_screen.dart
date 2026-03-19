import 'package:flutter/material.dart';
import '../../services/firebase_service.dart';
import '../../models/book_model.dart'; // Ensure this matches your model's file name

class HomeScreen extends StatelessWidget {
  final FirebaseService _firebaseService = FirebaseService();

  // A simple popup dialog to add books directly to the cloud
  void _showAddBookDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final authorCtrl = TextEditingController();
    final qtyCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Cloud Book'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Book Title')),
            TextField(controller: authorCtrl, decoration: const InputDecoration(labelText: 'Author Name')),
            TextField(controller: qtyCtrl, decoration: const InputDecoration(labelText: 'Quantity'), keyboardType: TextInputType.number),
          ],
        ),
    actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // 1. Tell Firebase to log out
              await _firebaseService.signOut(); 
              
              // 2. The crucial "Async Gap" check!
              if (!context.mounted) return; 
              
              // 3. Safely change the screen
              Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cloud Library System'),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _firebaseService.signOut(); // Secure Google Sign-Out
              Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
      // StreamBuilder listens to Firestore in real-time!
      body: StreamBuilder<List<Book>>(
        stream: _firebaseService.getBooksStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No Books in Firestore. Add some!', style: TextStyle(fontSize: 18)));
          }

          final books = snapshot.data!;
          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.cloud_done, color: Colors.teal),
                  title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Author: ${book.author} | Qty: ${book.quantity}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _firebaseService.deleteBookFromCloud(book.id), // Delete from Firestore
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () => _showAddBookDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}