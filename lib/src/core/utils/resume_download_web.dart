// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;

Future<bool> downloadResumeImpl() async {
  final anchor =
      html.AnchorElement(href: '/assets/assets/documents/MUHAMMAD_WAQAS.pdf')
        ..download = 'MUHAMMAD_WAQAS.pdf'
        ..style.display = 'none';

  html.document.body?.children.add(anchor);
  anchor.click();
  anchor.remove();
  return true;
}
