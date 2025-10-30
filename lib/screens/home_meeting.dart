import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/resources/start_meeting_method.dart';
import 'package:videos_con/widgets/custom_button_meeting.dart';

import '../provider/new_meeting_provider.dart';

class HomeMeeting extends ConsumerStatefulWidget {
  const HomeMeeting({super.key});

  @override
  ConsumerState<HomeMeeting> createState() => _HomeMeetingState();
}

class _HomeMeetingState extends ConsumerState<HomeMeeting> {
  late TextEditingController meetingIdController = TextEditingController();

  late TextEditingController usernameController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    final meetingState = ref.read(meetingProvider);
    meetingIdController = TextEditingController(text: meetingState.roomID);
    usernameController = TextEditingController(
      text: FirebaseAuth.instance.currentUser!.displayName ?? "",
    );
    super.initState();
  }

  @override
  void dispose() {
    meetingIdController.dispose();
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final meetingState = ref.watch(meetingProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(233, 233, 233, 0.4549019607843137),
        title: Text('Start a meeting'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            //show meeting id randomly generated
            SizedBox(
              height: 60,
              child: TextField(
                readOnly: true,
                textAlign: TextAlign.center,
                controller: meetingIdController,
                decoration: InputDecoration(
                  fillColor: Colors.green.withAlpha(30),
                  filled: true,
                  border: InputBorder.none,
                  hintText: 'Meeting Id :${meetingState.roomID}',
                  hintStyle: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ),

            SizedBox(
              height: 60,
              child: TextField(
                textAlign: TextAlign.center,
                controller: usernameController,
                decoration: InputDecoration(
                  fillColor: Colors.green.withAlpha(30),
                  filled: true,
                  border: InputBorder.none,
                  hintText: 'Username',
                  hintStyle: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ),
            //toggle mic
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: SwitchListTile.adaptive(
                title: Text('Mute Microphone'),
                value: meetingState.isMicOff,
                onChanged: (val) => {
                  ref.read(meetingProvider.notifier).toggleMic(val),
                },
              ),
            ),
            //toggle camera
            SwitchListTile.adaptive(
              title: Text('Turn Off Camera'),
              value: meetingState.isCameraOff,
              onChanged: (val) => {
                ref.read(meetingProvider.notifier).toggleCamera(val),
              },
            ),

            // start option to start meeting
            Padding(
              padding: const EdgeInsets.only(top:10.0),
              child: CustomButtonMeeting(text: 'Start a meeting', onPressed:(){
                // call starting method with name input
                 startmetting(ref, context, usernameController);
              }),
            ),
          ],
        ),
      ),
    );
  }
}
