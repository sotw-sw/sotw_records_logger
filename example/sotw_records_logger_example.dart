import 'package:logger/logger.dart';
import 'package:sotw_records_logger/sotw_records_logger.dart';

void main() {
  final logger = Logger(
    filter: ProductionFilter(),
    printer: SimplePrinter(printTime: true, colors: false),
    output: RecordsLogOutput(),
  );

  logger.i('save to $recordsDefaultFilename');

  logger.i('test');

  for (final l in RecordsLogOutput.records) {
    print(l);
  }
}
