import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/helado_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // READ
  Stream<List<HeladoModel>> getHelados() {
    return _db.collection('helados').snapshots().map((snapshot) => snapshot.docs
        .map((doc) => HeladoModel.fromMap(doc.data(), doc.id))
        .toList());
  }

  // CREATE
  Future<void> addHelado(HeladoModel helado) {
    return _db.collection('helados').add(helado.toMap());
  }

  // UPDATE
  Future<void> updateHelado(HeladoModel helado) {
    return _db.collection('helados').doc(helado.id).update(helado.toMap());
  }

  // DELETE
  Future<void> deleteHelado(String id) {
    return _db.collection('helados').doc(id).delete();
  }
}
