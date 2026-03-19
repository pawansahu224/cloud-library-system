import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/book_model.dart'; // Ensure this points to your Book class

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // --- GOOGLE AUTHENTICATION ---
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // For web, Google Sign-In works directly with Firebase Auth
      GoogleAuthProvider googleProvider = GoogleAuthProvider();
      return await _auth.signInWithPopup(googleProvider);
    } catch (e) {
      print("Google Sign-In Error: $e");
      return null;
    }
  }

  Future<void> signOut() async {
    // Try to log out of Google, but don't crash if it fails
    try {
      await _googleSignIn.signOut();
    } catch (e) {
      print("Google SignOut Error (Ignored): $e");
    }
    
    // Always log out of Firebase Auth
    await _auth.signOut();
  }

  // --- FIRESTORE DATABASE (CLOUD JSON) ---
  Stream<List<Book>> getBooksStream() {
    return _firestore.collection('books').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Book.fromJson(doc.data()..addAll({'id': doc.id}));
      }).toList();
    });
  }

  Future<void> addBookToCloud(Book book) async {
    await _firestore.collection('books').doc(book.id).set(book.toJson());
  }

  Future<void> updateBookInCloud(Book book) async {
    await _firestore.collection('books').doc(book.id).update(book.toJson());
  }

  Future<void> deleteBookFromCloud(String id) async {
    await _firestore.collection('books').doc(id).delete();
  }
}