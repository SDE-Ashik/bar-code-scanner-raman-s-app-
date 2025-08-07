import '../models/barcode_model.dart';
import '../services/storage_service.dart';

class BarcodeRepository {
  final StorageService _storageService;

  BarcodeRepository(this._storageService);

  Future<void> initialize() async {
    await _storageService.initialize();
  }

  Future<bool> addBarcode(String code, String type, {String? description}) async {
    // Check if barcode already exists
    final existingBarcodes = _storageService.getAllBarcodes();
    final isDuplicate = existingBarcodes.any((barcode) => barcode.code == code);
    
    if (isDuplicate) {
      return false; // Barcode already exists
    }

    final barcode = BarcodeModel(
      code: code,
      type: type,
      scannedAt: DateTime.now(),
      description: description,
    );
    await _storageService.addBarcode(barcode);
    return true; // Successfully added
  }

  List<BarcodeModel> getAllBarcodes() {
    return _storageService.getAllBarcodes();
  }

  bool isBarcodeExists(String code) {
    final existingBarcodes = _storageService.getAllBarcodes();
    return existingBarcodes.any((barcode) => barcode.code == code);
  }

  Future<void> deleteBarcode(int index) async {
    await _storageService.deleteBarcode(index);
  }

  Future<void> clearAllBarcodes() async {
    await _storageService.clearAllBarcodes();
  }
}
