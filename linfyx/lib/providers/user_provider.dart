import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:linfyx/models/user.dart';

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final userProvider = StreamProvider.autoDispose<AppUser?>((ref) {
  final authState = ref.watch(authStateChangesProvider);
  final firestore = ref.watch(firestoreProvider);

  if (authState.asData?.value != null) {
    final userDoc = firestore.collection('users').doc(authState.asData!.value!.uid);
    return userDoc.snapshots().map((doc) {
      if (doc.exists) {
        return AppUser(
          uid: doc.id,
          email: doc.data()!['email'],
          partnerId: doc.data()!['partnerId'],
        );
      }
      return null;
    });
  }
  return Stream.value(null);
});
