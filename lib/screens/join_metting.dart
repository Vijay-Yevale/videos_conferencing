import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/provider/join_meeting_provider.dart';
import 'package:videos_con/resources/join_meeting_method.dart';
import 'package:videos_con/widgets/custom_button_meeting.dart';



class JoinMetting extends ConsumerStatefulWidget {
  const JoinMetting({super.key});

  @override
  ConsumerState<JoinMetting> createState() => _HomeMeetingState();
}

class _HomeMeetingState extends ConsumerState<JoinMetting> {
  late TextEditingController meetingIdController = TextEditingController();

  late TextEditingController usernameController = TextEditingController();
  @override
  void initState() {
    // Initialize the controller only
    meetingIdController = TextEditingController();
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
    final state = ref.watch(JoinProvider);
    final notifier = ref.read(JoinProvider.notifier);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(233, 233, 233, 0.4549019607843137),
        title: Text('Join meeting'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //show meeting id randomly generated
            SizedBox(
              height: 65,
              child: TextField(
                controller: meetingIdController,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  fillColor: Colors.green.withAlpha(30),
                  errorText: state.errorMessage,
                  filled: true,
                  border: InputBorder.none,
                  hintText: 'Meeting Id',
                  hintStyle: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ),
            SizedBox(height: 10),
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
            //join button
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: CustomButtonMeeting(
                text: 'Join',
                onPressed: () {
                  // call join method with given details of user
                 joinMeetingMethod(ref, usernameController, meetingIdController, context);
                },
              ),
            ),
            SizedBox(height: 10,),
            Text('Join Options',style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.black54,


            ),),
            //toggle mic
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: SwitchListTile.adaptive(
                title: Text('Don`t connect to Mic'),
                value: state.isMicOff,
                onChanged: notifier.toggleMic,
              ),
            ),
            //toggle camera
            SwitchListTile.adaptive(
              title: Text('Turn Off Video'),
              value: state.isCameraOff,
              onChanged: notifier.toggleCamera,
            ),
          ],
        ),
      ),
    );
  }
}
