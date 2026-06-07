import 'package:cloud_firestore/cloud_firestore.dart';

import '../data/makeup_looks_data.dart';
import '../models/makeup_look_model.dart';
import '../utils/app_logger.dart';

class MakeupLooksService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<MakeupLook>> getMakeupLooksByOccasion(String occasion) async {
    try {
      final normalized = occasion.toLowerCase();
      final snapshot = await _firestore
          .collection('makeup_looks')
          .where('occasion', isEqualTo: normalized)
          .limit(6)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => MakeupLook.fromJson(doc.data()))
            .toList();
      }
    } catch (e) {
      AppLogger.w('Error fetching makeup looks from Firestore (using local fallback): $e', tag: 'MakeupLooks');
    }

    return makeupLooksByOccasion[occasion.toLowerCase()] ?? [];
  }

  Future<MakeupLook?> getMakeupLookById(String id) async {
    try {
      final doc = await _firestore.collection('makeup_looks').doc(id).get();
      if (doc.exists && doc.data() != null) {
        return MakeupLook.fromJson(doc.data()!);
      }
    } catch (e) {
      AppLogger.w('Error fetching makeup look from Firestore: $e', tag: 'MakeupLooks');
    }

    for (final looks in makeupLooksByOccasion.values) {
      for (final look in looks) {
        if (look.id == id) {
          return look;
        }
      }
    }
    return null;
  }

  Future<List<MakeupLook>> searchMakeupLooks(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      return [];
    }

    try {
      final snapshot = await _firestore.collection('makeup_looks').get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => MakeupLook.fromJson(doc.data()))
            .where((look) => look.name.toLowerCase().contains(q))
            .take(20)
            .toList();
      }
    } catch (e) {
      AppLogger.w('Error searching makeup looks in Firestore: $e', tag: 'MakeupLooks');
    }

    final results = <MakeupLook>[];
    for (final looks in makeupLooksByOccasion.values) {
      for (final look in looks) {
        if (look.name.toLowerCase().contains(q)) {
          results.add(look);
        }
      }
    }
    return results.take(20).toList();
  }

  Future<List<MakeupLook>> getPopularMakeupLooks() async {
    try {
      final snapshot = await _firestore.collection('makeup_looks').limit(10).get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs
            .map((doc) => MakeupLook.fromJson(doc.data()))
            .toList();
      }
    } catch (e) {
      AppLogger.w('Error fetching popular looks from Firestore: $e', tag: 'MakeupLooks');
    }

    return makeupLooksByOccasion.values
        .expand((looks) => looks)
        .take(10)
        .toList();
  }
}
