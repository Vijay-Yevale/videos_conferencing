import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/model/join_meeting_model.dart';

// join meeting
class JoinMeetingNotifier extends StateNotifier<JoinMeetingModel> {
  JoinMeetingNotifier()
    : super(
        JoinMeetingModel(isMicOff: false, isCameraOff: false, errorMessage: null),
      );
// toogle mic state
  void toggleMic(bool value) => state = state.copyWith(isMicOff: value);

  // toogle camera state
  void toggleCamera(bool value) => state = state.copyWith(isCameraOff: value);

  // provide error message when there is error
  void setError(String? message) =>
      state = state.copyWith(errorMessage: message);
}

// dispose the state automatically when it is not in used
final JoinProvider =
    StateNotifierProvider.autoDispose<JoinMeetingNotifier, JoinMeetingModel>(
      (ref) => JoinMeetingNotifier(),
    );
