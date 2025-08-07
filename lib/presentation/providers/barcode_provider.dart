import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/barcode_model.dart';
import '../../data/repository/bar_code_repository.dart';
import '../../core/utils/csv_helper.dart';
import 'package:share_plus/share_plus.dart';
import 'package:cross_file/cross_file.dart';
import '../../data/services/storage_service.dart';

final storageServiceProvider = Provider((ref) => StorageService());

final barcodeRepositoryProvider = Provider((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return BarcodeRepository(storageService);
});

final barcodeProvider = StateNotifierProvider<BarcodeNotifier, List<BarcodeModel>>((ref) {
  final repository = ref.watch(barcodeRepositoryProvider);
  return BarcodeNotifier(repository);
});

class BarcodeNotifier extends StateNotifier<List<BarcodeModel>> {
  final BarcodeRepository _repository;

  BarcodeNotifier(this._repository) : super([]) {
    _initialize();
  }

  Future<void> _initialize() async {
    await _repository.initialize();
    _loadBarcodes();
  }

  void _loadBarcodes() {
    state = _repository.getAllBarcodes();
  }

  Future<bool> addBarcode(String code, String type, {String? description}) async {
    final success = await _repository.addBarcode(code, type, description: description);
    if (success) {
      _loadBarcodes();
    }
    return success;
  }

  bool isBarcodeExists(String code) {
    return _repository.isBarcodeExists(code);
  }

  Future<void> deleteBarcode(int index) async {
    await _repository.deleteBarcode(index);
    _loadBarcodes();
  }

  Future<void> clearAllBarcodes() async {
    await _repository.clearAllBarcodes();
    _loadBarcodes();
  }

  Future<void> exportToCsv() async {
    if (state.isEmpty) return;
    
    try {
      final csvPath = await CsvHelper.getCsvFilePath(state);
      await SharePlus.instance.share(ShareParams(files: [XFile(csvPath)]));
    } catch (e) {
      throw Exception('Failed to export CSV: $e');
    }
  }
}
