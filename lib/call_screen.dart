// ignore_for_file: depend_on_referenced_packages, unused_import, deprecated_member_use

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:zego_cloud_app/constant.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import 'constant.dart';

class CallingPage extends StatefulWidget {
  const CallingPage({super.key, required this.callID});

  final String callID;

  @override
  State<CallingPage> createState() => _CallingPageState();
}

class _CallingPageState extends State<CallingPage> {
  late final String userId;

  @override
  void initState() {
    super.initState();
    // 👇 unique userID banega time-based
    userId = DateTime.now().millisecondsSinceEpoch.toString();

    if (kDebugMode) {
      print("🟢 Joining Call => callID: ${widget.callID}, userID: $userId");
    }
  }

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltCall(
      appID: AppConstant.appId,
      appSign: AppConstant.appSinIn,
      userID: userId,
      userName: 'user_$userId',
      callID: widget.callID,
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
        ..turnOnCameraWhenJoining = true
        ..turnOnMicrophoneWhenJoining = true
        ..topMenuBar.isVisible = true
        ..bottomMenuBarConfig = ZegoBottomMenuBarConfig(
          isVisible: true,
          margin: const EdgeInsets.only(bottom: 100),
          buttons: [
            ZegoCallMenuBarButtonName.toggleMicrophoneButton,
            ZegoCallMenuBarButtonName.toggleCameraButton,
            ZegoCallMenuBarButtonName.hangUpButton,
            ZegoCallMenuBarButtonName.chatButton,
            // ZegoCallMenuBarButtonName.beautyEffectButton,
            ZegoCallMenuBarButtonName.switchCameraButton,
          ],
        )
        ..topMenuBar.buttons = [
          ZegoCallMenuBarButtonName.minimizingButton,
          ZegoCallMenuBarButtonName.showMemberListButton,
          ZegoCallMenuBarButtonName.soundEffectButton,
        ],
    );
  }
}
