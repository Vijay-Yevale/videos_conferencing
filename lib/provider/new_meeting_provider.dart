import '../model/new_meeting_model.dart';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MeetNotifier extends StateNotifier<MeetingState> {
  MeetNotifier()
    : super(
        MeetingState(
          isMicOff: false,
          isCameraOff: false,
          roomID: (Random().nextInt(900000) + 100000).toString(), 

        ),
      );

  void toggleMic(bool value) => state = state.copyWith(isMicOff: value);
  void toggleCamera(bool value) => state = state.copyWith(isCameraOff: value);
}

final meetingProvider =
    StateNotifierProvider.autoDispose<MeetNotifier, MeetingState>(
      (ref) => MeetNotifier(),
    );
