import 'package:flutter/material.dart';

Widget buildJitsiMeetEmbedImpl({
  required String roomName,
  required String displayName,
}) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(
        'Embedded Jitsi calls are currently available on web in this build.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          height: 1.5,
          color: Colors.black54,
        ),
      ),
    ),
  );
}
