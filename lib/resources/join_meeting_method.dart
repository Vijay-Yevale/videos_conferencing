import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/provider/join_meeting_provider.dart';
import 'package:videos_con/screens/waiting_room_screen.dart';
import 'package:videos_con/utils/utils.dart';

void joinMeetingMethod(
  WidgetRef ref,
  TextEditingController usernameController,
  TextEditingController meetingIdController,
  BuildContext context,
) async {
  final username = usernameController.text.trim();
  final meetingId = meetingIdController.text.trim();

  // user login in firebase
  final user = FirebaseAuth.instance.currentUser!;

  // riverpod notifier to change the state of join meeting

  final notifier = ref.read(JoinProvider.notifier);
 final state = ref.read(JoinProvider);

  if (meetingId.isEmpty || username.isEmpty) {
    notifier.setError('Room Id is required');
    return;
  }
  final doc = await FirebaseFirestore.instance
      .collection('rooms')
      .doc(meetingId)
      .get();

  if (!doc.exists) {
    // if no room is exists
    notifier.setError('No room Id is found');
    showSnackBar(context, 'No room Id is found');
    return;
  }

  //Add users in waiting list of room , status="Waiting"
  // host need to approve the user to join;

  await FirebaseFirestore.instance
      .collection('rooms')
      .doc(meetingId)
      .collection('waitingList')
      .doc(user.uid)
      .set({
    "name": username,
    "status": "waiting",

  });
  // Navigate to waiting approval screen
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => WaitingRoomScreen(
        roomID: meetingId,
        userID: user.uid,
        isMicOff: state.isMicOff,
        isCameraOff: state.isCameraOff,
      ),
    ),
  );



  showSnackBar(context, 'Waiting for admin approval');
}