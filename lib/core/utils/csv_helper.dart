import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import '../../data/models/barcode_model.dart';

class CsvHelper {
  static Future<String> generateCsv(List<BarcodeModel> barcodes) async {
    final List<List<dynamic>> rows = [
      ['Code', 'Type', 'Scanned At', 'Description'], // Header
    ];

    for (final barcode in barcodes) {
      rows.add([
        barcode.code,
        barcode.type,
        barcode.scannedAt.toIso8601String(),
        barcode.description ?? '',
      ]);
    }

    return const ListToCsvConverter().convert(rows);
  }

  static Future<File> saveCsvToFile(String csvContent, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$fileName');
    await file.writeAsString(csvContent);
    return file;
  }

  static Future<String> getCsvFilePath(List<BarcodeModel> barcodes) async {
    final csvContent = await generateCsv(barcodes);
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'barcodes_$timestamp.csv';
    final file = await saveCsvToFile(csvContent, fileName);
    return file.path;
  }
}
