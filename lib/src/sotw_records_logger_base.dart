import 'dart:io';

import 'package:logger/logger.dart';

class RecordsLogOutput extends LogOutput {
  static List<String> records = [];

  @override
  void output(OutputEvent event) {
    records.addAll(event.lines);
  }
}

extension TimeFormat on int {
  String tfmt({int pad = 2}) {
    String s = toString();
    s = s.padLeft(pad, '0');
    return s;
  }
}

String get recordsDefaultFilename {
  final now = DateTime.now();
  return '${Platform.executable}_${now.year.tfmt(pad: 4)}${now.month.tfmt()}${now.day.tfmt()}_${now.hour.tfmt()}${now.minute.tfmt()}${now.second.tfmt()}.log';
}
