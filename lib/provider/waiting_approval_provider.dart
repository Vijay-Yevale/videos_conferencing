// This provider that listen approval status of user in room
// it return actual updates from firestore

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final approveStatusProvider =
    StreamProvider.family<
      Map<String, dynamic>?,// type of return data
      (String roomID, String userID) // input argument
    >((ref, arg) {
      final (roomID, userID) = arg;
      // firestore path
      return FirebaseFirestore.instance
          .collection('rooms')
          .doc(roomID)
          .collection('waitingList')
          .doc(userID)
          .snapshots()
          .map((doc) => doc.data()); // convert document snapshot to map
    });
