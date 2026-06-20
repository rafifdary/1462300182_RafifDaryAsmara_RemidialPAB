import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> saveUser({
    required String uid,
    required String nama,
    required String email,
    required String instagram,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'nama': nama,
      'email': email,
      'instagram': instagram,
      'createdAt': Timestamp.now(),
    });
  }

  Future<DocumentSnapshot> getUser(String uid) async {
    return await _firestore.collection('users').doc(uid).get();
  }

  String get currentUid => _auth.currentUser!.uid;

  Future<void> addFavorite({
    required String id,
    required String title,
    required String imageUrl,
    required String summary,
    required String newsSite,
    required String publishedAt,
    required String url,
  }) async {
    await _firestore
        .collection('users')
        .doc(currentUid)
        .collection('favorites')
        .doc(id)
        .set({
          'id': id,
          'title': title,
          'imageUrl': imageUrl,
          'summary': summary,
          'newsSite': newsSite,
          'publishedAt': publishedAt,
          'url': url,
          'createdAt': FieldValue.serverTimestamp(),
        });
  }

  Future<void> removeFavorite(String id) async {
    await _firestore
        .collection('users')
        .doc(currentUid)
        .collection('favorites')
        .doc(id)
        .delete();
  }

  Future<bool> isFavorite(String id) async {
    final doc = await _firestore
        .collection('users')
        .doc(currentUid)
        .collection('favorites')
        .doc(id)
        .get();

    return doc.exists;
  }

  Stream<QuerySnapshot> getFavorites() {
    return _firestore
        .collection('users')
        .doc(currentUid)
        .collection('favorites')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
