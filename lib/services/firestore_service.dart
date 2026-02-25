import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/bus_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> updateBusLocation(BusModel bus) async {
    await _db.collection('buses').doc(bus.id).set(bus.toMap());
  }

  Stream<List<BusModel>> getAllBuses() {
    return _db.collection('buses').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BusModel.fromFirestore(doc.id, doc.data());
      }).toList();
    });
  }
}