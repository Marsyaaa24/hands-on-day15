import 'package:cloud_firestore/cloud_firestore.dart';

class NoteService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>> getNotes() {
    return _db
        .collection("notes")
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              final data = d.data();
              data['id'] = d.id;
              return data;
            }).toList());
  }

  Future<void> addNote(String title, String content) {
    return _db.collection("notes").add({
      "title": title,
      "content": content,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateNote(String id, String title, String content) {
    return _db.collection("notes").doc(id).update({
      "title": title,
      "content": content,
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteNote(String id) {
    return _db.collection("notes").doc(id).delete();
  }
}
