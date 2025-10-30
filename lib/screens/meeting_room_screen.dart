import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:videos_con/provider/new_meeting_provider.dart';
import 'package:videos_con/screens/waiting_approval_screen.dart';
import 'package:videos_con/utils/utils.dart';
import 'package:zego_uikit_prebuilt_video_conference/zego_uikit_prebuilt_video_conference.dart';
import '../provider/join_meeting_provider.dart';
import '../provider/meeting _room_provider.dart';
import '../secrets/keys.dart';
import 'app_main_screen.dart';

class MeetingRoomScreen extends ConsumerStatefulWidget {
  final String name;
  final String roomID;
  final bool isMicOff;
  final bool isCameraOff;
  final bool isHost;

  const MeetingRoomScreen({
    super.key,
    required this.roomID,
    required this.isMicOff,
    required this.name,
    required this.isCameraOff,
    required this.isHost,
  });

  @override
  ConsumerState<MeetingRoomScreen> createState() => _MeetingRoomScreenState();
}

class _MeetingRoomScreenState extends ConsumerState<MeetingRoomScreen> {
  @override
  Widget build(BuildContext context) {
    final elapseTime = ref.watch(RoomProvider).elapsedTime;
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Stack(
          children: [
            ZegoUIKitPrebuiltVideoConference(
              appID: appId,
              appSign: appSign,
              userID: user?.uid ?? "",
              userName: widget.name,
              conferenceID: widget.roomID.trim(),
              config: ZegoUIKitPrebuiltVideoConferenceConfig()
                ..turnOnCameraWhenJoining = !widget.isCameraOff
                ..turnOnMicrophoneWhenJoining = !widget.isMicOff
                ..layout = ZegoLayout.gallery()
                ..topMenuBarConfig = ZegoTopMenuBarConfig(
                  isVisible: true,
                  backgroundColor: Colors.transparent,
                  title: "",
                  buttons: [
                    ZegoMenuBarButtonName.switchCameraButton,
                    ZegoMenuBarButtonName.toggleScreenSharingButton,
                  ],
                  extendButtons: [
                    if (widget.isHost)
                      StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('rooms')
                            .doc(widget.roomID)
                            .collection('waitingList')
                            .where('status', isEqualTo: 'waiting')
                            .snapshots(),
                        builder: (context, snapshot) {
                          final waitingCount = snapshot.data?.docs.length ?? 0;
                          return IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => WaitingApprovalScreen(
                                    roomID: widget.roomID,
                                  ),
                                ),
                              );
                            },
                            icon: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                const Icon(Icons.people, color: Colors.white),
                                if (waitingCount > 0)
                                  Positioned(
                                    right: 0,
                                    top: -5,
                                    child: CircleAvatar(
                                      radius: 8,
                                      backgroundColor: Colors.red,
                                      child: Text(
                                        waitingCount.toString(),
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                  ],
                )
                ..bottomMenuBarConfig = ZegoBottomMenuBarConfig(
                  maxCount: 6,
                  style: ZegoMenuBarStyle.light,
                  buttons: [
                    ZegoMenuBarButtonName.toggleMicrophoneButton,
                    ZegoMenuBarButtonName.toggleCameraButton,
                    ZegoMenuBarButtonName.leaveButton,
                    ZegoMenuBarButtonName.chatButton,
                  ],
                  extendButtons: [
                    IconButton(
                      onPressed: () async {
                        final roomSnapshot = await FirebaseFirestore.instance
                            .collection("rooms")
                            .doc(widget.roomID)
                            .get();
                        final hostId = roomSnapshot['hostId'] ?? "";
                        final currentUsers = ZegoUIKit().getAllUsers();
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.black54,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),
                          builder: (_) =>
                              _buildMemberList(hostId, currentUsers),
                        );
                      },
                      icon: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(Icons.group, color: Colors.white),
                          Positioned(
                            right: -4,
                            top: -4,
                            child: CircleAvatar(
                              radius: 6,
                              backgroundColor: Colors.red,
                              child: Text(
                                ZegoUIKit().getAllUsers().length.toString(),
                                style: const TextStyle(
                                  fontSize: 8,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
                ..onLeave = () {
                  ZegoUIKit().leaveRoom();
                  ref.invalidate(meetingProvider);
                  ref.invalidate(RoomProvider);
                  ref.invalidate(JoinProvider);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const AppMainScreen()),
                  );
                },
            ),
            if (widget.isHost)
              Positioned(
                top: 16,
                left: 20,
                child: Text(
                  'RoomID: ${widget.roomID}  $elapseTime',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            Positioned(
              top: 9,
              right: 14,
              child: Text(
                ZegoUIKit().getAllUsers().length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberList(String hostId, List<ZegoUIKitUser> currentUsers) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.keyboard_arrow_down_outlined,
                  size: 30,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "Members (${currentUsers.length})",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const Divider(color: Colors.black26),
          const SizedBox(height: 5),
          Expanded(
            child: StreamBuilder<List<ZegoUIKitUser>>(
              stream: ZegoUIKit().getUserListStream(),
              initialData: currentUsers,
              builder: (_, snapshot) {
                final participants = snapshot.data ?? [];
                if (participants.isEmpty) {
                  return const Center(
                    child: Text(
                      "No participants yet",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: participants.length,
                  itemBuilder: (context, index) {
                    final user = participants[index];
                    final isHost = user.id == hostId;
                    return ListTile(
                      leading: StreamBuilder<DocumentSnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection("users")
                            .doc(user.id)
                            .snapshots(),
                        builder: (context, userSnapshot) {
                          String? photoUrl;
                          if (userSnapshot.hasData &&
                              userSnapshot.data!.exists) {
                            final userData =
                                userSnapshot.data!.data()
                                    as Map<String, dynamic>?;
                            photoUrl = userData?['photoUrl'];
                          }
                          if (photoUrl == null &&
                              user.id ==
                                  FirebaseAuth.instance.currentUser?.uid) {
                            photoUrl =
                                FirebaseAuth.instance.currentUser?.photoURL;
                          }
                          return CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 20,
                            backgroundImage:
                                photoUrl != null && photoUrl.isNotEmpty
                                ? NetworkImage(photoUrl)
                                : const NetworkImage(
                                    "https://cdn.pixabay.com/photo/2023/02/18/11/00/icon-7797704_640.png",
                                  ),
                          );
                        },
                      ),
                      title: Text(
                        _getUserDisplayName(user, isHost),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: isHost
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                      trailing: _buildUserStatusIcons(user),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getUserDisplayName(ZegoUIKitUser user, bool isHost) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final isCurrentUser = user.id == currentUserId;
    String displayName = user.name;
    if (isCurrentUser) displayName += " (You)";
    if (isHost) displayName += " (Host)";
    return displayName;
  }

  Widget _buildUserStatusIcons(ZegoUIKitUser user) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.isHost &&
            user.id != FirebaseAuth.instance.currentUser?.uid) ...[
          const SizedBox(width: 8),
          IconButton(
            onPressed: () => _showRemoveUserDialog(user),
            icon: const Icon(Icons.remove_circle, color: Colors.red),
          ),
        ],
        ValueListenableBuilder(
          valueListenable: user.microphone,
          builder: (_, isMicOn, __) => Icon(
            isMicOn ? Icons.mic : Icons.mic_off,
            color: Colors.white24,
            size: 20,
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  void _showRemoveUserDialog(ZegoUIKitUser user) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Remove User"),
          content: Text("Remove ${user.name} from the meeting?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ref.read(RoomProvider.notifier).removeUser(user);
                showSnackBar(context, '${user.name} removed from the meeting');
              },
              child: const Text("Remove"),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
          ],
        );
      },
    );
  }
}
