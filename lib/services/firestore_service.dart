import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/service_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user ID
  String get userId {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('User is not logged in.');
    }

    return user.uid;
  }

  // Get user's service collection
  CollectionReference<Map<String, dynamic>> get _servicesCollection {
    return _firestore.collection('users').doc(userId).collection('services');
  }

  // CREATE - Add new service
  Future<void> addService(ServiceModel service) async {
    await _servicesCollection.add(service.toMap());
  }

  // READ - Get all services
  Stream<List<ServiceModel>> getServices() {
    return _servicesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ServiceModel.fromFirestore(doc))
              .toList(),
        );
  }

  // UPDATE - Edit existing service
  Future<void> updateService(ServiceModel service) async {
    await _servicesCollection.doc(service.id).update(service.toMap());
  }

  // DELETE - Remove service
  Future<void> deleteService(String serviceId) async {
    await _servicesCollection.doc(serviceId).delete();
  }
}
