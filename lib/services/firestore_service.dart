
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> saveScanRecord({
    required String userId,
    required int groups,
    required double size,
  }) async {
    await firestore.collection('scan_records').add({
      'userId': userId,
      'groups': groups,
      'size': size,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getScanRecords(
      String userId,
      ) {
    return firestore
        .collection('scan_records')
        .where('userId', isEqualTo: userId)
        .snapshots();
  }
}
