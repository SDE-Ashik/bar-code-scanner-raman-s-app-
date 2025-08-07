import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../models/barcode_model.dart';

class StorageService {
  static const String _boxName = 'barcodes';
  late Box<BarcodeModel> _box;

  Future<void> initialize() async {
    final appDocumentDir = await getApplicationDocumentsDirectory();
    Hive.init(appDocumentDir.path);
    
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(BarcodeModelAdapter());
    }
    
    _box = await Hive.openBox<BarcodeModel>(_boxName);
  }

  Future<void> addBarcode(BarcodeModel barcode) async {
    await _box.add(barcode);
  }

  List<BarcodeModel> getAllBarcodes() {
    return _box.values.toList();
  }

  Future<void> deleteBarcode(int index) async {
    await _box.deleteAt(index);
  }

  Future<void> clearAllBarcodes() async {
    await _box.clear();
  }

  Future<void> close() async {
    await _box.close();
  }
}
