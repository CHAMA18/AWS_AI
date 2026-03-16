export 'voice_reply_service_base.dart';

import 'voice_reply_service_base.dart';
import 'voice_reply_service_stub.dart'
    if (dart.library.html) 'voice_reply_service_web.dart';

VoiceReplyService createVoiceReplyService() => createVoiceReplyServiceImpl();
