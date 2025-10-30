class MeetingState {
  final bool isMicOff;
  final bool isCameraOff;
  final String roomID;

  const MeetingState({
    required this.isMicOff,
    required this.isCameraOff,
   required  this.roomID,
  });

  MeetingState copyWith({
    bool? isMicOff,
    bool? isCameraOff,
    String? roomId,
  }) {
    return MeetingState(
      isMicOff: isMicOff ?? this.isMicOff,
      isCameraOff: isCameraOff ?? this.isCameraOff,
      roomID: roomId ?? roomID,
    );
  }
}
