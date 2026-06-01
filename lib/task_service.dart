import 'package:cloud_firestore/cloud_firestore.dart';
import 'task.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'tasks';

  Stream<List<Task>> getTasks() {
    return _firestore
        .collection(_collection)
        .orderBy('title')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Task.fromMap(doc.id, doc.data()))
            .toList());
  }

  Future<void> addTask(String title) async {
    await _firestore.collection(_collection).add({
      'title': title,
      'done': false,
    });
  }

  Future<void> toggleTask(Task task) async {
    await _firestore.collection(_collection).doc(task.id).update({
      'done': !task.done,
    });
  }
}
