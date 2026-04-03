import 'resume_download_stub.dart'
    if (dart.library.html) 'resume_download_web.dart';

Future<bool> downloadResume() => downloadResumeImpl();
