import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/provider/new_meeting_provider.dart';
import 'package:videos_con/screens/meeting_room_screen.dart';

void startmetting(
  WidgetRef ref,
  BuildContext context,
  TextEditingController username,
) async {
  final currentUser = FirebaseAuth.instance.currentUser;

  final state = ref.read(meetingProvider);
  // store the room Id in firestore
  await FirebaseFirestore.instance.collection('rooms').doc(state.roomID).set({
    "createdBy": currentUser?.uid,
    "hostId": currentUser?.uid,
    "hostName": currentUser?.displayName,
    "timeStamp": FieldValue.serverTimestamp(),
    "roomId": state.roomID,
  });
  //if matches with room id then it redirect to room
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => MeetingRoomScreen(
        roomID: state.roomID,
        isMicOff: state.isMicOff,
        name: username.text,
        isCameraOff: state.isCameraOff,
        isHost: true,
      ),
    ),
  );


}
