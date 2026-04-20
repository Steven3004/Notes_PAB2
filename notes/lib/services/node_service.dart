import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:notes/models/note.dart';
import 'package:path/path.dart' as path;

class NodeService {
  static final FirebaseFirestore _database = FirebaseFirestore.instance;
  static final CollectionReference _notesCollection = _database.collection(
    'notes',
  );
  static final FirebaseStorage _storage = FirebaseStorage.instance;

  static Future<void> addNote(Note note) async {
    Map<String, dynamic> newNote = {
      'title': note.title,
      'description': note.description,
      "image_Url": note.imageUrl,
      "created_At": FieldValue.serverTimestamp(),
      "updated_At": FieldValue.serverTimestamp(),
    };
    await _notesCollection.add(newNote);
  }

  static Stream<List<Note>> getNoteList() {
    return _notesCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return Note(
          id: doc.id,
          title: data['title'],
          description: data['description'],
          createdAt: data['created_At'] != null
              ? data['created_At'] as Timestamp
              : null,
          updatedAt: data['updated_At'] != null
              ? data['updated_At'] as Timestamp
              : null,
        );
      }).toList();
    });
  }

  static

}
