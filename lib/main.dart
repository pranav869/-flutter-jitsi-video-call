import 'package:flutter/material.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: VideoCallPage(),
    );
  }
}

class VideoCallPage extends StatefulWidget {
  const VideoCallPage({super.key});

  @override
  State<VideoCallPage> createState() => _VideoCallPageState();
}

class _VideoCallPageState extends State<VideoCallPage> {
  final TextEditingController roomController =
      TextEditingController(text: "AutoDoctorRoom123");

  final JitsiMeet _jitsiMeet = JitsiMeet();

  void joinMeeting() {
    var options = JitsiMeetConferenceOptions(
      room: roomController.text,
      userInfo: JitsiMeetUserInfo(
        displayName: "User",
      ),
      configOverrides: {
        "startWithAudioMuted": false,
        "startWithVideoMuted": false,
      },
    );

    _jitsiMeet.join(options);
  }

  @override
  void dispose() {
    roomController.dispose();
    super.dispose(); // ❌ NO removeAllListeners in new SDK
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Jitsi Video Call")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: roomController,
              decoration: const InputDecoration(
                labelText: "Room Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: joinMeeting,
              child: const Text("Join Video Call"),
            ),
          ],
        ),
      ),
    );
  }
}