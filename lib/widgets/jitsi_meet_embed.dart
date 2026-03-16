import 'package:flutter/widgets.dart';

import 'jitsi_meet_embed_stub.dart'
    if (dart.library.html) 'jitsi_meet_embed_web.dart';

Widget buildJitsiMeetEmbed({
  required String roomName,
  required String displayName,
}) {
  return buildJitsiMeetEmbedImpl(
    roomName: roomName,
    displayName: displayName,
  );
}
