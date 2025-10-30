import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/provider/waiting_approval_provider.dart';
import 'package:videos_con/screens/meeting_room_screen.dart';
import 'package:videos_con/widgets/three_bouncing_dot.dart';

class WaitingRoomScreen extends ConsumerWidget {
  final String roomID;
  final String userID;
  final bool isMicOff;
  final bool isCameraOff;
  const WaitingRoomScreen({
    super.key,
    required this.roomID,
    required this.userID,
    required this.isMicOff,
    required this.isCameraOff,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // waatches approvestatus provider using roomID and userID
    final statusAsync = ref.watch(approveStatusProvider((roomID, userID)));
    return statusAsync.when(
      data: (data) {
        final status =
            data?['status']; // status may be approved,rejected and null
        if (status == "approved") {
          // Navigation to room screen
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MeetingRoomScreen(
                  roomID: roomID,
                  isMicOff: isMicOff,
                  name: data?["name"] ?? "",
                  isCameraOff: isCameraOff,
                  isHost: false,
                ),
              ),
            );
          });
        } else if (status == "rejected") {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: Text('Approval is denied')),
          );
        }

        // if host is not decided yet or status is null

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Waiting for Approval of host',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 5),

              // custom bouncing dot widget to show approval process
              ThreeBouncingDot(),
            ],
          ),
        );
      },
      // if something went wrong
      error: (err, _) => Scaffold(body: Center(child: Text('Error :${err}'))),
      // while fetching
      loading: () => Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
