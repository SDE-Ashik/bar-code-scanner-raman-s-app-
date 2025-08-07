import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'barcode_model.g.dart';

@HiveType(typeId: 0)
class BarcodeModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String code;

  @HiveField(2)
  final String type;

  @HiveField(3)
  final DateTime scannedAt;

  @HiveField(4)
  final String? description;

  BarcodeModel({
    String? id,
    required this.code,
    required this.type,
    required this.scannedAt,
    this.description,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'type': type,
      'scannedAt': scannedAt.toIso8601String(),
      'description': description,
    };
  }

  factory BarcodeModel.fromMap(Map<String, dynamic> map) {
    return BarcodeModel(
      id: map['id'] ?? const Uuid().v4(),
      code: map['code'] ?? '',
      type: map['type'] ?? '',
      scannedAt: DateTime.parse(map['scannedAt']),
      description: map['description'],
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BarcodeModel && other.code == code;
  }

  @override
  int get hashCode => code.hashCode;
}
