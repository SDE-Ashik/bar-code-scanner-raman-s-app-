import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

final scannerProvider = StateNotifierProvider<ScannerNotifier, ScannerState>((ref) {
  return ScannerNotifier();
});

class ScannerState {
  final bool isScanning;
  final String? lastScannedCode;
  final String? lastScannedType;

  ScannerState({
    this.isScanning = false,
    this.lastScannedCode,
    this.lastScannedType,
  });

  ScannerState copyWith({
    bool? isScanning,
    String? lastScannedCode,
    String? lastScannedType,
  }) {
    return ScannerState(
      isScanning: isScanning ?? this.isScanning,
      lastScannedCode: lastScannedCode ?? this.lastScannedCode,
      lastScannedType: lastScannedType ?? this.lastScannedType,
    );
  }
}

class ScannerNotifier extends StateNotifier<ScannerState> {
  ScannerNotifier() : super(ScannerState());

  void startScanning() {
    state = state.copyWith(isScanning: true);
  }

  void stopScanning() {
    state = state.copyWith(isScanning: false);
  }

  void clearLastScan() {
    state = state.copyWith(
      lastScannedCode: null,
      lastScannedType: null,
    );
  }
}
