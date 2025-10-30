class JoinMeetingModel{
  final bool isMicOff;
  final bool isCameraOff;
  final String? errorMessage;

  // Constructor with named parameters
  JoinMeetingModel({
    required this.isMicOff,
    required this.isCameraOff,
    this.errorMessage,
  });

  // creating a copyWith method for immutability
  JoinMeetingModel copyWith({
    bool? isMicOff,
    bool? isCameraOff,
    String? errorMessage,
  }) {
    return JoinMeetingModel(
      isMicOff: isMicOff ?? this.isMicOff,
      isCameraOff: isCameraOff ?? this.isCameraOff,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
