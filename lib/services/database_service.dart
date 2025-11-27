import 'package:firebase_database/firebase_database.dart';
import '../models/item.dart';

class DatabaseService {
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  DatabaseReference _userItemsRef(String uid) =>
      _db.ref().child('usuarios').child(uid).child('itens');

  Future<void> addItem(String uid, Item item) async {
    final ref = _userItemsRef(uid).push();
    await ref.set(item.toMap());
  }

  Query itemsQuery(String uid) => _userItemsRef(uid).orderByChild('data');

  Future<void> removeItem(String uid, String key) async {
    await _userItemsRef(uid).child(key).remove();
  }
}
