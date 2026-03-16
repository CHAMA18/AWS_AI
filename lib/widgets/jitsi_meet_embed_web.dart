import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';

int _jitsiViewCount = 0;

Widget buildJitsiMeetEmbedImpl({
  required String roomName,
  required String displayName,
}) {
  return _JitsiMeetEmbedWeb(
    roomName: roomName,
    displayName: displayName,
  );
}

class _JitsiMeetEmbedWeb extends StatefulWidget {
  const _JitsiMeetEmbedWeb({
    required this.roomName,
    required this.displayName,
  });

  final String roomName;
  final String displayName;

  @override
  State<_JitsiMeetEmbedWeb> createState() => _JitsiMeetEmbedWebState();
}

class _JitsiMeetEmbedWebState extends State<_JitsiMeetEmbedWeb> {
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewType = 'presencekeeper-jitsi-${_jitsiViewCount++}';

    ui_web.platformViewRegistry.registerViewFactory(_viewType, (viewId) {
      final frame = html.IFrameElement()
        ..src =
            'https://meet.jit.si/${widget.roomName}'
            '#userInfo.displayName="${Uri.encodeComponent(widget.displayName)}"'
            '&config.prejoinPageEnabled=false'
            '&config.startWithAudioMuted=false'
            '&config.startWithVideoMuted=false'
            '&interfaceConfig.DISABLE_JOIN_LEAVE_NOTIFICATIONS=true'
        ..style.border = '0'
        ..style.width = '100%'
        ..style.height = '100%'
        ..allow =
            'camera; microphone; fullscreen; display-capture; autoplay; clipboard-write'
        ..allowFullscreen = true;

      return frame;
    });
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}
